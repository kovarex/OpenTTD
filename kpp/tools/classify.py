# Groups the errors of a kpp log (--check's, or a build's with code generation's) by root cause (the scope doc's
# table). usage: classify.py LOG
import re, sys, collections
log = open(sys.argv[1], encoding='utf-8', errors='replace').read().split('\n')
errs = [l.split(': error: ', 1)[1] for l in log if ': error: ' in l]
STD = {'std::in_place_type','ranges','monostate','back_insert_iterator','byteswap','integral','default_sentinel_t','std::Variant','locale','bit_cast','std::in_place_index','views','span','unreachable','to_underlying','countr_zero','popcount','has_single_bit','bit_width','countl_zero'}
MACRO = {'MKCOLOUR','MKCOLOUR_XXXX','MKCOLOUR_X00X','MKCOLOUR_0XX0','MKCOLOUR_XX00','MKCOLOUR_00XX','MKCOLOUR_0X0X','MKCOLOUR_X0X0','SLE_OBJECT_ADDRESS','SLE_GLOBAL_ADDRESS','S','A','T','Y','W','pf','economy','game_creation','vehicle','construction','difficulty','linkgraph','lengthof','TARGET','ISREFCOUNTED','_ss','_sharedstate','_integer','sarg1','sarg2','sarg0','SQ_MALLOC','CHECK','ai','script','station','order','gui','locale_settings','network','sound','news_display','music','company','_table','_closure','_array','_string','_userdata','_class','_instance','_float','_rawval','type','_funcproto','_generator','_nativeclosure','_outer','_weakref','_userpointer','_refcounted','_delegable','STK','sq_aux_paramscheck','_GUARD','_FINISH','_RET_SUCCEED'}
cats = collections.Counter(); names = collections.defaultdict(collections.Counter)
for e in errs:
    m = re.match(r"'([^']*)' is not declared", e)
    n = m.group(1) if m else None
    if 'scoped enum is named through its enum' in e: c = 'scoped enumerators in case labels'
    elif e.startswith('codegen does not support a call to') and 'could not be deduced' in e: c = 'calls whose template arguments are not deduced (CommandHelper::PostFromNet, ...)'
    elif e.startswith('codegen does not support a call that did not resolve'): c = 'calls that did not resolve (code generation)'
    elif e.startswith('codegen does not support this kind of range'): c = 'ranges code generation does not support'
    elif e.startswith('the braces of a function argument name their type'): c = 'braces of a pack expansion naming their type (MakeParameters)'
    elif e.startswith('codegen does not support a conversion from std::Tuple'): c = 'tuples converted to tuples of references (commands)'
    elif e.startswith('codegen does not support the layout of'): c = 'layouts with an unknown type (code generation)'
    elif e.startswith('codegen does not support'): c = 'other code generation gaps'
    elif ', whose definition failed' in e: c = 'uses of globals whose definition failed'
    elif "__VA_OPT__" in e: c = '__VA_OPT__ in variadic macros (Debug, GrfMsg, ...)'
    elif n == 'fmt' or 'IConsolePrint' in e or 'format_append' in e or 'format_to' in e or n in ('format', 'format_to', 'print'): c = 'fmt formatting'
    elif n == 'nlohmann': c = 'nlohmann json'
    elif n in STD or (n and n.startswith('std::')) or 'did you mean std::' in e or 'std::WString does not convert' in e or 'std::InitializerList' in e: c = 'standard library gaps'
    elif n in MACRO: c = 'macros left unexpanded (saveload, tables, Squirrel)'
    elif 'scoped enum is named through its enum' in e: c = 'scoped enumerators in case labels'
    elif 'does not convert to WindowNumber' in e or 'no constructor of Hotkey' in e or 'InvalidateWindow' in e or 'ScaleGUITrad' in e: c = 'explicit conversions (WindowNumber, Hotkey, ...)'
    elif 'static assertion' in e: c = 'static assertions not evaluated'
    elif ' is private to ' in e or 'top-level names are global' in e: c = 'file-private names and clashes'
    elif n: c = 'other undeclared names'
    else: c = 'other'
    cats[c] += 1
    if n: names[c][n] += 1
tot = sum(cats.values())
print('total', tot)
for c, v in cats.most_common():
    print(f'{v:6d} {100*v/tot:5.1f}%  {c}   e.g. ' + ', '.join(f'{k} {x}' for k, x in names[c].most_common(6)))
