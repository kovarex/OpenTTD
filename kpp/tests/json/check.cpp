// What OpenTTD asks of nlohmann json 3.11.3, printed, and the same calls on random values and documents: built with
// OpenTTD's own src/3rdparty/nlohmann/json.hpp, its output is what check.kpp, the kpp port's, must print (run.sh).
#include <cmath>
#include <cstring>
#include <cstdint>
#include <iostream>
#include <limits>
#include <string>
#include <string_view>
#include "nlohmann/json.hpp"

enum class Mood { Happy, Sad, Unknown };
NLOHMANN_JSON_SERIALIZE_ENUM(Mood, {
	{Mood::Unknown, nullptr},
	{Mood::Happy, "happy"},
	{Mood::Sad, "sad"},
})

static void show(const std::string &label, const nlohmann::json &j)
{
	std::cout << label << ": " << j.dump() << " | " << j.type_name() << " " << j.size() << " " << j.empty() << "\n";
}

template <typename F>
static void attempt(const std::string &label, F f)
{
	try {
		f();
		std::cout << label << ": no exception\n";
	} catch (const nlohmann::json::exception &e) {
		std::cout << label << ": " << e.id << " " << e.what() << "\n";
	}
}

static uint64_t rng = 0x9E3779B97F4A7C15ull;

static uint64_t nextRandom()
{
	rng ^= rng << 13;
	rng ^= rng >> 7;
	rng ^= rng << 17;
	return rng;
}

static uint64_t belowRandom(uint64_t n) { return nextRandom() % n; }

static const double POW10[] = {1.0, 10.0, 100.0, 1000.0, 10000.0, 100000.0, 1000000.0, 10000000.0, 100000000.0, 1000000000.0};
static const uint8_t STRING_BYTES[] = {97, 98, 34, 92, 47, 10, 9, 1, 31, 127, 195, 169, 226, 130, 172, 240, 159, 152, 128, 255, 237, 160, 32, 122};
static const uint8_t PARSE_BYTES[] = {123, 125, 91, 93, 58, 44, 34, 92, 47, 110, 116, 114, 117, 102, 97, 108, 115, 101, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 46, 101, 69, 43, 45, 32, 10, 120, 117, 100, 56, 97, 98, 1, 195, 169, 255};
static const char *const PIECES[] = {"a", "é", "€", "😀", "\"", "\\", "\n", "\x01", " ", "/"};
static const char *const KEYS[] = {"a", "b", "name", "", "é", "list"};
static const char *const SEEDS[] = {
	R"({"name": "x", "population": 120, "city": true, "x": 1.5, "y": -2, "list": [1, 2]})",
	R"([1, -2.5e3, "aé😀", null, false, {"k": []}])",
	R"({"files": [{"filename": "a.dll", "signature": "0011"}], "n": 18446744073709551615})",
	R"("text with \"escapes\" \\ \/ \b\f\n\r\t")",
	R"(-0.000123e-4)",
	R"({"a":{"b":{"c":[[], {}, [1, [2, [3]]]]}}})",
	R"( true )",
	R"([0.1, 1e308, -1e-308, 123456789012345678901234567890])"
};

static nlohmann::json randomValue(int depth)
{
	switch (belowRandom(depth > 2 ? 6 : 8)) {
		case 0: return nullptr;
		case 1: return belowRandom(2) == 1;
		case 2: return static_cast<int64_t>(nextRandom());
		case 3: return nextRandom();
		case 4: {
			uint64_t a = belowRandom(2000001);
			uint64_t b = belowRandom(10);
			return static_cast<double>(static_cast<int64_t>(a) - 1000000) / POW10[b];
		}
		case 5: {
			std::string s;
			uint64_t n = belowRandom(5);
			for (uint64_t i = 0; i < n; i++) s += PIECES[belowRandom(10)];
			return s;
		}
		case 6: {
			nlohmann::json a = nlohmann::json::array();
			uint64_t n = belowRandom(4);
			for (uint64_t i = 0; i < n; i++) a.push_back(randomValue(depth + 1));
			return a;
		}
		default: {
			nlohmann::json o = nlohmann::json::object();
			uint64_t n = belowRandom(4);
			for (uint64_t i = 0; i < n; i++) {
				std::string key = KEYS[belowRandom(6)];
				o[key] = randomValue(depth + 1);
			}
			return o;
		}
	}
}

// Random values, strings, mutated documents and random documents, from one xorshift sequence that check.kpp repeats.
static void randomChecks()
{
	for (int i = 0; i < 20000; i++) {
		uint64_t bits = nextRandom();
		double d;
		memcpy(&d, &bits, 8);
		std::cout << nlohmann::json(d).dump() << ((i % 8 == 7) ? "\n" : " ");
	}
	for (int i = 0; i < 5000; i++) {
		uint64_t a = belowRandom(2000001);
		uint64_t b = belowRandom(10);
		double d = static_cast<double>(static_cast<int64_t>(a) - 1000000) / POW10[b];
		std::cout << nlohmann::json(d).dump() << ((i % 8 == 7) ? "\n" : " ");
	}
	for (int i = 0; i < 5000; i++) {
		uint32_t bits = static_cast<uint32_t>(nextRandom());
		float f;
		memcpy(&f, &bits, 4);
		std::cout << nlohmann::json(f).dump() << ((i % 8 == 7) ? "\n" : " ");
	}
	for (int i = 0; i < 2000; i++) {
		uint64_t bits = nextRandom();
		uint64_t shift = belowRandom(64);
		std::cout << nlohmann::json(static_cast<int64_t>(bits) >> shift).dump() << " " << nlohmann::json(bits >> shift).dump() << ((i % 4 == 3) ? "\n" : " ");
	}
	for (int i = 0; i < 3000; i++) {
		std::string s;
		uint64_t n = belowRandom(10);
		for (uint64_t k = 0; k < n; k++) s.push_back(static_cast<char>(STRING_BYTES[belowRandom(24)]));
		nlohmann::json j = s;
		attempt("string " + std::to_string(i), [&j] { std::cout << j.dump() << " " << j.dump(-1, ' ', true) << "\n"; });
	}
	for (int i = 0; i < 6000; i++) {
		std::string text = SEEDS[belowRandom(8)];
		uint64_t mutations = 1 + belowRandom(3);
		for (uint64_t m = 0; m < mutations; m++) {
			uint64_t kind = belowRandom(3);
			uint64_t where = nextRandom();
			char what = static_cast<char>(PARSE_BYTES[belowRandom(45)]);
			if (kind == 2) {
				text.insert(where % (text.size() + 1), 1, what);
			} else if (text.empty()) {
				continue;
			} else if (kind == 1) {
				text.erase(where % text.size(), 1);
			} else {
				text[where % text.size()] = what;
			}
		}
		attempt("parse " + text, [&text] { std::cout << nlohmann::json::parse(text).dump(2) << "\n"; });
		auto quiet = nlohmann::json::parse(text, nullptr, false);
		std::cout << "  quiet: " << quiet.is_discarded() << " " << (quiet.is_discarded() ? std::string("-") : quiet.dump()) << "\n";
	}
	nlohmann::json previous;
	for (int i = 0; i < 400; i++) {
		nlohmann::json j = randomValue(0);
		int indent = static_cast<int>(belowRandom(5)) - 1;
		char indent_char = belowRandom(2) == 1 ? '\t' : ' ';
		std::cout << j.dump() << "\n" << j.dump(indent, indent_char) << "\n";
		std::cout << (nlohmann::json::parse(j.dump()) == j) << (j == previous) << " " << j.type_name() << " " << j.size() << j.empty() << j.count("a") << j.contains("b") << ":";
		for (auto &[key, value] : j.items()) std::cout << " " << key << "=" << value.type_name();
		std::cout << "\n";
		attempt("at " + std::to_string(i), [&j] { std::cout << j.at("name").dump() << "\n"; });
		attempt("index " + std::to_string(i), [&j] { std::cout << j.at(1).dump() << "\n"; });
		previous = j;
	}
}

int main()
{
	nlohmann::json survey;
	show("null", survey);
	survey["name"] = "GCC";
	survey["version"] = 13;
	survey["negative"] = -5;
	survey["unsigned"] = 5u;
	survey["big"] = std::numeric_limits<uint64_t>::max();
	survey["least"] = std::numeric_limits<int64_t>::min();
	survey["half"] = 1.5;
	survey["whole"] = 100.0;
	survey["yes"] = true;
	survey["nothing"] = nullptr;
	survey["nested"]["a"]["b"] = std::string("c");
	survey["view"] = std::string_view("sv");
	survey["mood"] = Mood::Sad;
	survey["Zebra"] = 1;
	survey["apple"] = 2;
	std::cout << survey.dump() << "\n";
	std::cout << survey.dump(4) << "\n";
	std::cout << survey.dump(2, '\t') << "\n";
	std::cout << survey.dump(0) << "\n";

	nlohmann::json list = nlohmann::json::array();
	show("array", list);
	list.push_back(1);
	list.push_back("two");
	list.push_back(nlohmann::json::object());
	list.push_back(nlohmann::json::array());
	list.emplace_back(3.25);
	list.push_back({{"name", "x"}, {"version", 2}, {"state", Mood::Happy}});
	list.push_back({1, 2, 3});
	show("list", list);
	std::cout << list.dump(4) << "\n";
	nlohmann::json empties = {{"a", nlohmann::json::array()}, {"o", nlohmann::json::object()}};
	std::cout << empties.dump(4) << "\n";

	for (double d : {0.0, -0.0, 1.0, -1.0, 0.1, 0.5, 1.0 / 3, 2.0 / 3, 100.0, 1e15, 1e16, 1e17, 1e20, 1e21, 1e22, 1.5e300, 1e-4, 1e-5, 1e-6, 1e-7, 123.456, 9007199254740993.0, 5e-324, 1.7976931348623157e308, 0.30000000000000004, 1234567.0, 12345678.9, std::nan(""), std::numeric_limits<double>::infinity(), -std::numeric_limits<double>::infinity()}) {
		std::cout << nlohmann::json(d).dump() << " ";
	}
	std::cout << "\n";
	for (float f : {1.1f, 0.1f, 3.0f, 16777217.0f, 1e-10f}) std::cout << nlohmann::json(f).dump() << " ";
	std::cout << "\n";
	for (int64_t i : {int64_t{0}, int64_t{-1}, int64_t{9}, int64_t{10}, int64_t{-10}, int64_t{1234567890123}, std::numeric_limits<int64_t>::max()}) std::cout << nlohmann::json(i).dump() << " ";
	std::cout << "\n";

	nlohmann::json text = std::string("q\"b\\s/n\nt\tr\rb\bf\fc\x01\x1f\x7f é € 😀");
	std::cout << text.dump() << "\n";
	std::cout << text.dump(-1, ' ', true) << "\n";
	attempt("bad utf-8", [] { nlohmann::json(std::string("ab\xff")).dump(); });
	attempt("bad utf-8 2", [] { nlohmann::json(std::string("\xc3")).dump(); });
	attempt("bad utf-8 3", [] { nlohmann::json(std::string("x\xe2\x82y")).dump(); });

	const char *inputs[] = {
		R"({"b": 1, "a": [true, false, null, -0, 0.5, 1e2, 1E-2, -12.5e+3, 18446744073709551615, 18446744073709551616, -9223372036854775808, -9223372036854775809, "xé😀\n\/"]})",
		R"([])", R"({})", R"( 7 )", R"("s")", R"([1, 2,])", R"({"a" 1})", R"([1 2])", R"(01)", R"(1.)", R"(-)", R"(tru)", R"("\x")", R"("\ud800")", "\"a\x01\"", R"({"a":1}x)", "", R"([[[]]])", R"({"a":{"b":[1,{"c":null}]}})", R"(1e400)", R"(-1e400)", R"("\u0000")",
	};
	for (const char *input : inputs) {
		attempt(std::string("parse ") + input, [input] { std::cout << nlohmann::json::parse(input).dump() << "\n"; });
		auto quiet = nlohmann::json::parse(input, nullptr, false);
		std::cout << "  quiet: " << quiet.is_discarded() << " " << quiet.is_object() << " " << quiet.type_name() << " " << (quiet.is_discarded() ? std::string("-") : quiet.dump()) << "\n";
	}

	nlohmann::json parsed = nlohmann::json::parse(R"({"name": "x", "population": 120, "city": true, "x": 1.5, "y": -2, "list": [1, 2]})");
	std::string name;
	parsed.at("name").get_to(name);
	int population = 0;
	parsed.at("population").get_to(population);
	bool city = false;
	parsed.at("city").get_to(city);
	std::cout << name << " " << population << " " << city << " " << parsed.at("x").get<float>() << " " << parsed.at("y").get<float>() << " " << parsed["population"].get<int64_t>() << "\n";
	std::cout << parsed.contains("name") << parsed.contains("nope") << parsed.count("x") << parsed.count("z") << " " << parsed.is_object() << parsed.is_array() << parsed["x"].is_number() << parsed["population"].is_number() << parsed["name"].is_string() << parsed["city"].is_boolean() << parsed["list"].is_array() << "\n";
	attempt("at missing", [&parsed] { parsed.at("missing"); });
	attempt("get string of number", [&parsed] { parsed.at("population").get<std::string>(); });
	attempt("get bool of string", [&parsed] { parsed.at("name").get<bool>(); });
	attempt("get int of string", [&parsed] { parsed.at("name").get<int64_t>(); });
	attempt("index a string", [&parsed] { parsed["name"]["x"] = 1; });
	attempt("push to object", [&parsed] { parsed.push_back(1); });
	attempt("at of array", [&parsed] { parsed["list"].at("k"); });
	std::cout << parsed["x"].get<int64_t>() << " " << parsed["y"].get<double>() << " " << parsed["population"].get<double>() << " " << parsed["city"].get<int>() << "\n";
	for (auto &[key, value] : parsed.items()) std::cout << key << "=" << value.dump() << " ";
	std::cout << "\n";
	for (auto &value : parsed) std::cout << value.dump() << ";";
	std::cout << "\n";
	for (auto &value : parsed["list"]) std::cout << value.dump() << ";";
	std::cout << "\n";
	nlohmann::json number = 5;
	for (auto &value : number) std::cout << value.dump() << ";";
	for (auto &value : nlohmann::json()) std::cout << value.dump() << ";";
	std::cout << "\n";
	std::cout << parsed.erase("x") << parsed.erase("x") << " " << parsed.dump() << "\n";
	auto it = parsed.find("name");
	std::cout << (it != parsed.end()) << " " << it.key() << " " << it.value().dump() << " " << (*it).dump() << " " << (parsed.find("zz") == parsed.end()) << "\n";
	const std::string from_json = parsed["name"];
	std::cout << from_json << " " << parsed.value("name", std::string("none")) << " " << parsed.value("zz", std::string("none")) << " " << parsed.value("population", 0) << "\n";
	const nlohmann::json &constant = parsed;
	std::cout << constant["name"].dump() << " " << constant["list"][1].dump() << "\n";

	nlohmann::json a = 1, b = 1u, c = 1.0, d = "1", e = nullptr, f = nlohmann::json::array();
	std::cout << (a == b) << (a == c) << (b == c) << (a == d) << (e == nullptr) << (f == nlohmann::json::array()) << (a != d) << "\n";
	std::cout << (nlohmann::json("sad") == nlohmann::json(Mood::Sad)) << " " << nlohmann::json(Mood::Unknown).dump() << " " << static_cast<int>(nlohmann::json("happy").get<Mood>()) << " " << static_cast<int>(nlohmann::json("other").get<Mood>()) << "\n";
	std::cout << static_cast<int>(parsed.type()) << static_cast<int>(nlohmann::json().type()) << static_cast<int>(nlohmann::json(1u).type()) << static_cast<int>(nlohmann::json(-1).type()) << static_cast<int>(nlohmann::json(1.0).type()) << "\n";
	randomChecks();
	return 0;
}
