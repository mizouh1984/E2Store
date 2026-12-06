#!/bin/sh
# ==============================================================================
# mizou1984 Exclusive E2 Store — Official Public Installer (v6.4.0)
# Includes: Full-HD Grid UI (96px Icons) + Mini-TV + Auto-Picon Studio + Batch Install/Remove
#           + Live Execution Console (Hide-to-TV) + 6 Languages + 10 Themes + 5 Skin Layouts
# Works on ALL Enigma2 Images (OpenATV, OpenPLi, OpenBH, Egami, PurE2, VTi, DreamOS)
# Supports Python 2.7 & Python 3.x (3.9 -> 3.14+)
# ==============================================================================

PLUGIN_DIR="/usr/lib/enigma2/python/Plugins/Extensions/Mizou1984Store"
PLUGIN_DIR64="/usr/lib64/enigma2/python/Plugins/Extensions/Mizou1984Store"
STATE_DIR="/etc/mizou1984_store"

echo "============================================================"
echo "  Installing mizou1984 E2 Store v6.4.0 (mizou1984 Exclusive)"
echo "  Flash & RAM Guard + Live Version + System Cleaner + Doctor"
echo "============================================================"

# Flash Space Guard before writing plugin files
FREE_MB=$(df -m /usr 2>/dev/null | awk 'NR==2 {print $4}' | tr -dc '0-9')
if [ -n "$FREE_MB" ] && [ "$FREE_MB" -lt 4 ]; then
  echo "[mizou1984] ERROR: Critically low internal flash space (${FREE_MB} MB free on /usr)!"
  echo "[mizou1984] Free at least 15 MB before updating to prevent flash corruption."
  exit 1
fi
[ -n "$FREE_MB" ] && echo "[mizou1984] Internal Flash Free: ${FREE_MB} MB (OK)"

rm -rf "$PLUGIN_DIR"
if [ -d "/usr/lib64/enigma2/python/Plugins/Extensions" ] && [ ! -L "/usr/lib64" ]; then
  rm -rf "$PLUGIN_DIR64"
fi
mkdir -p "$PLUGIN_DIR" "$STATE_DIR"
rm -f "$STATE_DIR/github.conf"
touch "$PLUGIN_DIR/__init__.py" "$STATE_DIR/installed.list" "$STATE_DIR/upstream_sha.db"
echo "6.4.0" > "$STATE_DIR/store_version.txt"

cat << 'EOF_MIZOU1984_ICON' > /tmp/mizou1984_icon.b64
iVBORw0KGgoAAAANSUhEUgAAAPAAAAB4CAMAAAD7aI8VAAACvlBMVEUEChYFDRkEEB0LDBIJEB0I
DhoDEyIDGy0JIS0BHTELHTEIGysDITQDJToDKD0CK0MBLEkCJkAFFigDMlMBOlQCPFsJOV0CQV0J
PGICPmEGNVoBMkwHGSUDaIYKl6kKt8oKw9kIzuMJ0eQHz+QHzuQMytkIl7QCSWUSjKwC+v4Gd5UM
3OsD8v4C7PwL6/sK8/4L4/MIhJoVt8YK1/cDp+kHd6kGcqMFeaIHd6cEa5kKqs4GyfYCQWMSvMsF
w/YIlskJW4cEPmcRS3YIRWcZWIgSTncfX5EHM04KvNYMFCAUGiULIjMBBBEBS2oDTHIJp7kK0+kJ
/P4GdI0D1v4CouoK4/4F4v4AAAsAAAIcISwlKjR5fIKlp6ueoaWgoqZRVV1eYmqDhot9gIZtcXcq
LjabnaHV1tjz8/P39/fa29w4PEXNztDv7+/n5+irrLFHS1N3eoD9/f2LjZJjZm1manGFh401OUIG
Y3oShZI0p7lPuspq0Nt22uSE3eZUyNUWlqa7vcBXW2Oj6vHa/f7z/f3j/f60+fu9v8Lf3+ED2P4l
l6un+vu5u74JNEIUh5c4s8QCV3a1trrFxsjd3uBFuMjL+/3q/v5p2OOX7PK7/P1u5u4NxtbE+/wB
U3IBW3qYmp5pbXM8QUpOUlqJ5e0HiaUPS1kro7fT/f6wsrWusLNcX2YonbMTFBtzdnzO0NKOkpeW
mZ2NkJXW19gEaZVAQ0yTlZoUdZMJVWggiJ3R09QSeIaX+vyF+PoT5/cMR1QQWGYMQE1O2ex7/PxZ
8/iK/P11+fsRqLUyxdRn+fwV4e0m9/1T+v1O5/I3+Pw55/Qs2e8o6fVb/P0S2OYS9/wKOUVG9/sU
ydcTqbcD5fUp4u0JCQ0N4O4DufQCsO4EZ5QHxuAWzvABnucT0N4OLzoLPEkJKzcQZnMUwM4RZ3QS
w9K+M5dqAAA0ZUlEQVR42t19+X8URf53d09PT4ZMMpOZDEMuQBCGDjOZACKLJAib3UcGOuCA2CN4
LAoS0KgRuQTJKiErxCAiiUQSWBSIx9cVF4+VHCAkGE4hXFlBVzkE/ovn86mju2cmuK/vD88vT2Wm
p7u6uqre9TmruqoiCAlBFERJkCTBBj8iCXApwge+AvuQG4JswysaT5PhLclGHycpbTIe7QJ/mNyS
eD42khYT2NhdG0kI0TQHG0tpw6rAJbtHYkSSHj7klGXPcyAwSFYCxJjgbHDbBvcwAxuFK0okKBjg
B07gQGIkfo036ZfcUiR+JvF79EfiqYyHeTCTWOJJlMQj6bnCIo2DZKZlJSdmYz4hmfWTkDwkSKKN
4LfbBEom+ojDkeZwOAekkV/8DoBz8peW5hiQnoYn5JaDpcFLZxpLw+Ppo5ARS+OEo5me5MnSpDsG
uPizaa50Gk9COk8zwJHudNE4VzrWgVcNMmLVZEWz7I38HQ7SIkhMG0IEwHYkNeEJCbC6MjIzM908
eNxJITMlBuKSkmV6sszHs2iK1PzIDQ99NstMk5Vlydc4ZmGSTHbpoc9iuZksn6T6GGeZ7syMDFea
l2EWCEsLVC4lUXE4MzOzsnzZ2X4MA+EbIB+/f5C/nzCQ/gTYVU7y/UC/p3c9998tPvD76Qcmn9JE
2eQqOzfPnZWZmYZ0JiJL6EsFPt+V4XYPLBg8ZOg999wzbPg9w8lhOF6Q83vvvYeEYfAdPhxvDMdT
noQ8A2mG8zT3JJwMH06fgXDvPUYYQWKG47PD7x3OTkkWI+5hd4wwDJ+/d4QZC1d4Sh/D3Ifhs8NJ
/qxm944YOmRkwUC3O8PFiGyn5BWAm11ud3DUMPX/wzBscNDtcTkIjTmFJUeGO7twNNwNhcIQiuAb
CofwQ3/oJb2yhIhxHbbcisAnwk6MmKJQamDZR5Ji8VoNR1SzGDgtUs1nQmGzsLAa5nXEyyJyFglT
HGESpxaP8XkyADE3UUDfDE9grAppxt03avz9JEyYAF9yxF/2ZYElmMBiMNX4CRPgU/gHlmI8PyGh
EHMqnMAT431IbKSdkBwmTrCkxcMf/oDp//AHVhhmyIonn/tZrvdbAqv5yAcmhUOqOrYkL4PRGMgr
pbs8/lJowckPTpmam5vr8/ngS34TfnLhiIH9DByYO2gghEGD4EPDHweV/XHqoD/C4Y80/OnPf/7T
n/9khv8Dn/4Cxv7JGv44heUAmeF3alnZ1EFlvJxBWDLUIBd+WZ1oDXMforX1kVrDRe7UKQ9OAhaZ
FvBkcBJLisvtewDoOw3gepxexavgJwofb9QLZ0o0Si69EKF4oxBHYiHgSVSJpkNUOokeMD0dAh4G
wId8aZgxYIATvjMgDJjhmkEiyBUGF1zNIHfT4ehIH+AY4ByQDl+HdwDml+7FEywDCsEqebEi9NfL
6gEVidLqYDzcoRUc4AHI04DIYz3uNIoYBDjLM0ZVix6cmpuliFSwBTvxK+3UkbTTKxpII9khyhop
ok2HGEEUkoImCHeP0swrrd8HiCGxk1+ROKkiKcUu8sKMWgi0ulhZ5iNTB1NQPLllDxaF1DGeTAeB
BwT2lI9WQw9MzXVCQgUeVOwC8cjQR8YrSZQxYzs9gEdmt0sIGe/CLfi1k1M7+/JzUSJ3IQfeKtZG
ksxTkrNkR/cwoRFlmTR2FG8qNAZKsmOF7KQuEq2HLIqMRJQ4CbQQnL6pD4RDo2d6XApxsByZnllq
aNIUwEuSSwqpAWCiVbFbq0rLsWNBIiMyJJSMWpvFUG4QfzcIitlDEUXq/SVkkNJKRjMZtbIbEaRN
sAEkWneeWnDmTpmkRgajpoY+heRylz2sFo3MyYIigMsJt9qxChIFaDdanTWBxArB+CgrWErmcJJA
FqSEOkvJKaBzhqwqsbupedj7e4rGpQhVoughh3PgnkEji2IPl7mdCBhU1uyIOm6KTxFoodijwwMl
nZLcuJKdfg3WMQpmHGEytyDIv09idOdJGnsCsawNzFk0CYtIZSk5P14TCbkG+JBFKNlT5qhFBe4M
LxSpZHhGxkCCPXBuF+xmg0r2fkROItKskOKI8EAqxawT6YtJgMHGyrfRp9CjEznXJFCM9XxJn1dE
1WfnTWEytWCth11OFB27NUOrsmBSjiikrKmPhCODAbAkKA63b4gafjA3g9BUEplsEoEwsbMupwV6
YnvbTeGSRVmgLMeDTIJkAzVLdLlk43fIQANkK2Gnnol9Mp1lWYGnWawsCppGict0tiJpGGOKMiGp
TJ9i9QUpfnCu+kCe2wFqw5GZPU19dLxvAGgQ1ihAR4UpJawLmrn0/HywbwDaCkUy6ibYZVpR8pjA
yMoawa7HdfhoOGpBucbGSAi8IBFjQsYqsDCb3SIEdgJLJ4FGCLr02LzH7JrG+VkSdWH6vHlRncbw
CuETUKjG4IjO3PFhdVqu20Eo7B8ae3SCz8GIR9QWEUU6iOB1Op1Z0E/Ngn6Wy5XuJZiZWiYsTXWi
YDelilgq6GTTykva/MefeOLJx5/SZUmy6GEgNyTCkR4cuKFGE+7LJjNTkv9lwdPzn34G8rIr2sJF
zy6uWLxk0VKdZaJNX/Dc8xWLK194USc50OemvwSPzJ+/4CmSG6Bx5I6fq07LRsCS0509Qp17v88h
mGJIsctIWxcOCGQHguXBgD/b4850DvCSYRNDpaIts5MepqGygKcBLDIuKVB7rgrDy3EZm9BOR7fQ
Dkgo7XYbh0f65SjRNGvGJ9qz+HAlAtaXVVSx8IqOaRRt6RIes1w36KutYHEv6DJlaW/u+CJ1aLbH
oTAKz53g8zKOQBmkNFK80KnI869ctfrVNWtfe23tutXVKwM+d6YrXZEMPYk+h4C+gM3gclmkdAKN
gGNmovZXKLuiaoEODEtYFgUANTgZwhOpZkDDYAM5FwxTxsL0Sni2agnoU/3FKjO8rkHravPITRrm
a8yiyPrrJLaiapFOHR8G2O9GwE4EPA4pLCnUkCn4wREfl8czs3rdG+treJ4bateuXul3Z6aBm8pN
v0Cl0aIgkU7YrAQRNvjfGAkAj4hjkMjtsg0HD+3EN7SRViKjlcSemAZVluPPkIcrwduS37QAroyC
fxt/0hJTMU/jgJezqCcpYLvg9Y1/FCgMhpgB3ng/lWEzKPkud97MTa+tt+SIh5q6dbOz3RnpiqhQ
9Uz8TOqiUb8M+BQYVbIZhpoBXkAAI8siTW0SUVESVxzkGm2yZJViXX+dUnCJIuuvVFnDK3FFm1dh
jVkep0okqr2VCFi0e333A2A/srTo9GRTljbVCSorb0Z9YPNrG6r6CbVvb6kHR1yyeDvwC/WkjCwa
fjczoISlCYUFosyYDmf0lxhGQmnCKXjF1N1Lz7Ey35Rl7Z2EWryjR7VnEmK2MgqL0XdZzBM6zVj0
5t5PKAxKS3S6c4dSpUUIRAwqsHOmO7itgT7W2PDGa++teW/t9iaGv+b9wjzgDqKvBbvpBtkNHc00
PtMhfwXmQBmmUiszFQVakTQIcTuIOUM9xsbtaVba1ioDsBitTID3/HRRfzwhpuIx2pbawiorYAzI
0jFQWk6itHJ3EMCEKsTdkJT0zLwtaxqrUHib164eU9ACYWdBYfW67Y2UyJsC9S7F2rdBHBIjqt30
O0WLlobSwWu1mc1hQ7YA2KC9qcfEhhRF7uGYRH03ymE8/tguerJCZ+2x9bG/05jdOnFr9Q/4U5yl
BUfu/WCW/B5DhudSGWYAoBHyCj6sQry12/bsLA+WBPaWle0tKwmWF+xbu6GqpqaqdTVBLJr+tCCT
Vy9GGxgehCS8/M5HH338zl9Ahi2EJ+9P8O2JQF6joJZn70+IviO8woQBActMR1csjM+jUR/ojHU/
iQuU+K8TfLL+dBJgye7gLI2APdk7mAzLxI1C+j5UsJ3AWldYHgwGAyVBDGWBsmBZcOe+N7ApNryd
jXJs+IKgqSTiyhE3EpsA3EGZmkFN0zX0/9ATlyQZb6GesFE9LGBK6nmhA0pUFnWYZZ1rn6o3o2Br
mLpmvP0XfTo92a0JW1kMwae/kEJhpqVRaUkD3NlchqkjBvoqb+WHiLfu0xZA6W8pBEMMYfWolQHA
XF64tqaqsar1U0BM+sXEl5F0Ddw5qLKOJ9hxJx4hYU5Eq+mQPwLXCXpIhbdkOBEEOKCWFiTyiAYC
LZBUom7I8JKovoyegKWmzsbf4wzwCp0AruCAxWeTANvFAT6DwpLTwx0P5jECkwfXIN7texDuytWv
tVJDXLP+jXWrykuAyOs2AOLaVXmZCnUasJu3cPfSpbvnifpTL2z96BMN+HvZR899tEzDuyt2L12x
Yvc8Ibp79+6lkAwSQlLgXll/7JmPnnt268u7dWK1F5J780RxHiRcsXSe/sLzlYspzv9hgJ8Fl4UC
+iz+GAfMWH8ZwSeYxgoBE/5zAODYNEphBGxQmAhwVvbq9TWNVdsLy4LB8k1vNFo1YcOa2RDZ8vb6
mg01H7ZkuqgUowj/A29/HP+cJHspLn5ETvZrhq5dwIWPhv26bNf/wjXvLnRRdfrMF5q+iCrZ+PTp
Nu546H/ngAkFKxDw8xSwxkpYRpSWZjpkhpZOz76fsrTEABcxXxo1dEbe7FqAs70QpLZgDcJtbNq+
ds2atXXECamtLi8LlK9b39jYuM3vTjcGaQjgt54iiqWq6rHlzLv7QFeYHwCAF1sAfwF2dJl5+aQO
9P6YqXN9PzlZBB2C+F+YlmYU/qeFwtMNwH8jZREKy/pnlkyZ7XD4xm/kSsvh8e+IGRSWJEd9+XuN
G2pqN+eUBWeDqq5av3Zf4c4taJZGvVoL162rg3sDLWsaN1Q0bM5z5XOlS2xPJfflP+Kk+6sm68yX
jj9mBfxyXExwlKC22sck4XJd30Us96I4qAQD8CuMwlxGUylMZNgefyIRMLIgAMbeEmFp6DzsAAp7
GGAlM29Ta2Nj675AMBtUdVXN9uqC8vJgThBs0syW2a+CM7J+Nch2wXbggrXBTIdIe+6Uwqnh+ekC
dy2tFK6o+iKuf2FN+KyALF1BKbyLUdgCOM5lWBTuBphQWCAXz5uAUeLALG1kgJHCQ00Kw2X52pr1
NWtbAoGW12qq1q8rKJ9ZPqVw0759mw60lJfPrN5eU9G6CezUp9AsDZvdLoUZ1bsArvpS6w9wVdXn
8eiShIQrdIOltV1cBC0U5ixtoXCllaUJYGh9wujPGTJMLCdSOMa0tMttVVqKy725YcOGhlHBQHBd
4+L1b7fMLC9YvR07TDVNoKNnlhV+WFNTW1gS2LK2sXXDGn+Gl6r2u1G46u+6Cdga/1V8aWLCz+Ka
IcOLUimsp1LYlGFTS9s1zHbxCzwDNPV2IZ13HkBpAYVHGBSWwAav29DQuKalzL+ptWbDNuDmr0GQ
G5tra1tBR29r+aa8sK6m6rWdwcDmptb1dSuh0agMU8CLP2Eqo2IZ660/rfP+cHz6s2++WVn55mIm
wxRBxd+/rGS1MwBr+6kMm4DfnA7JKywyXJFA4a0WwKjNK78yKIyIBafvfqCw350mCYqLaWnSW5Kc
mVu2tzY0VQcCW4CSa1vKg/9qAltUPXvnytmrwftas3Nmy6aGmvWbAoHyta0Nras9rgTAL8f1b8nJ
4/H4O6ReL+tGf1iJ2qNyNEoJtCy+gPxujbOTd0zAhpY2AC8xlJbYjwwLJoVlHRvr2fmmDBNfmgOm
SotQ2Emdjrx/1TY3oASDjDYVlpd9XVv14cESX16eJ89Xvrq1ah10I9Zt2LC2HFI0NLeuCWSmSxbA
y3RW+AJdp9ryC+4WLNCj5N3RPFrNpfGXWaUIlIqqrUKyDFsAV5osLTAZfol7Wku5DBMtTai99Rkr
YAk6D2SIh3pabmqWCIW9WXnbmpua3wb6vbdhw7qZ5Ss/rFm7Jc/tcjldGW6Pf9/6xn3lwdl165s2
Z/sL2hoa2nZmpklkdtc/mMQagLUnOWAuw9S1/5JcPT+d+SgAmLoUzwnM8ViOLE1uxfuhsEWGZe5L
M5b+QAefnHjaj7/CM2AjHqzzQHpLFhlWvFmBtc21dYXZgdl1rXXgerzduH0l4CUToBwZeSXbGrcX
lJW/2tDwajDQ8l5DcxPoadr/+QchkwWw/iSJMQETL0COU3jfyvpXiYD/IRhmiQHepfdrhw3ArN/5
Je88fImASS9y+TKrDKPjMcHQ0g53jmGWwK1c2V7btH1lIHtfU/N75cGC7Q2b8tw4hCXhqIArr3xt
w75g+ebahte2BILbmmubQYitLP3Kf6OwAhoYUT2uA+CKBMCiKcMGSytcaSFLU6UlSExp6axb9FRc
oP3EhRowEPH1PnklQYbRDj8aoyMe0PfNGRHrQMcDEDs9X9fVNb0HIryuqXZfSaC66f2WPJdDUdJx
2A68MPemprXfBAvaG+oKS3I21dY1vZqXQXoQBmAtFTAf4iFv9xg1PqO2pwKokMzSX6AMV1TdzSwJ
tmd5DkztsQGAd6PGAN7Sv7PGNCiMgA2ztAMAExkG/v5XbV3tumBn+XtNbZsDgW1tq1GAQYJdacjV
LvfO9u0FwZb3muqqc3K+bqurW5edqSRTGMtaoAFLV1gpvJz2ZZimeZGr4id1jbO01SwxlraneFqi
0XnQNaoO+Ejt41CAor2Dl9MTlJZddPomYG+JUpjJsJMC3lTXVrcN3Ir369oLQHO1f+12uzMObQrm
5UF/X3FkHv6ubVSwZVtd3Wq/f2d7W9v7Qep6JFMYNM8iJsOClaX5IPk8zQBsyrDF8SAUjv++42GH
nC3u+FINx5DQfXte+IyUnWSWuGuZvQOHab04+dDl+bTuCGAJFLS3vd8S+Obo0S1gkB4qaH5jU3l2
XobDkZn3dtenOeWr69pW+7O3UMDE9eCANdI3Ij0AwyzRvgwqLUHWP6FaV5bj1LuwAAYKV1DLnWKH
3+SAv4Wy/skAR7V575p45+sCuBhEZ30bn29laTs6HsjS3CwZY1oAeHVbd9c+f3ZBd9t35Xnl+1aW
ZAePbSlortrw2uZAnjszM/v7I5/6cz7t6nrb79/yflfX+8Esr9lb4oAT7bCFwrJOre9HepRROFWG
GeAET+tdmQF+F5wpZodBJ8cXGXgr52l2QdTIAN4L8flcS9NePnpaZvcweyizw9AX9mzq6kHAK4+2
g7oKZGeXjTl+Yvbs5rq2Da3rDvqzs7OrT1b7sjcdOQK2mgLOTDPMUoLSIoArrI4HmiX9Hcbx0XgS
Sz8naBww19IJLP06ldfHdLHSoPB8k8BVldMFu4xIgUdMwPQ1nTPXACwZdlikMtzV0/52dnb5+0dO
lWcHAgU7TredKRzTUHeyp66x9dWCQMC/8pvsvH093SDDK7u7j3wXyKCDqpyl/5vjwUYaDQo/2R+F
U7Q0sDTTUF/9D/PWP9OFhVXWgFqRDlUviz/NM6BvqhxWlvbkUE+LAM76ur2n+/vsbP8P368MBrbM
OtvTDYALm+tOnjvX3VzT9DbwuC8b+LoH6Dy7p7t7XSAj3xzxSKBwf46HxnpMCzXZ1NLPmBSuqOrf
tTTHpQ019ZkeZ+Oxzz7P9AJXaF+aFOZKazxoafoyzfClcaDYmXWw52jPukBeXgv0D8f0nus6eb7n
zIHChrqec+fOnWxvbnzjU+goBQq/Ozc7L+9gDzQO2GExRUujitKSZHg5ce3pgFNlVKBevkWG/2FS
2MrSnzDRFWSLgqIszQY1d8V305gVGh1EqVhIABMtTd8xO61amiktkGFB8mZ9c+pkz7kteQ9dCKwc
crq9+2zsfDcCru3p6Tl38uTJ9tbGDzetDIKzBYaquudo975MnP1kUlgzHY9FVsAVhKVlnTb9Vl2U
f8cspWrpd+XkFyvYH2adB534mDimRQfw3uTFGBS2aGllgCdnqNF5ULKyvz938vsWfyA4+HjPkYsx
VY0dAZZuaOruPnkSEZ+sa2xcW90CPFDv+/7cxXOroPNA7PC3nMKGlu6HpWVW6/1Iu/2MCjp1i54T
TaW1P8XTkpnTaAW8kHL3PK7tnmbSsVVnA3kWX5q8amG+NB/iIZ5H1qenxpQHg4WXTrYfPa+qEfU8
Adx85MipIRfPIWTUXutmB/3Z/ssXT17c4kojC2A4YI2x9HJNT3ItidLSeLsQO5xM4QSzhIAlEzAU
woblv6XD7p/FqRqrmCcwp/or2siY5dMsb/PdEhmmxQEAVFrniQxLZCJx+c6c4M5ZJ9q7T8difSpA
PnJmIlAYAE+Z/TYQ+ejJowC5eVtBednUgu+/v+Big/EWCldQlk7qDy/XoR/J+uy7dXuKDD+XIMNJ
FF4i0/f9RCW9Q35eilN9sPgxDvhJ3b6VqjM9YQBAEr0+1nlQkoZ4sEPkbxnce6794vlYBOFGznef
Ai3d3N51akrQP/t7wteosGtXFwTLAsEsB13hZALuX0sTT8uu72Z11IT+ZDipe2hlaXy5qD226NvK
rR/EWfcj/kES4MfZGMjrmgnYzh2PjZFpZCAe+8NolsgwraB4M/MKdpxs6zkRicWAnwEzKK2Jhc0N
4ES2ZOf5/F//GyGf62lfX/PGpjJ3ptMrJXQPNe137LDMsH0L4nM3lq7gWjpxXBoNqizo4nSBd/fn
G4A1jQJ+gdF8oa6/xFtM4L70HKK0gItdSOFxlMISOJqDz3a1XTx//nzsfAw/MZBh0NIA+FQwLyMz
My9YfQZs8rlzPW3r16896PYqbJ5uEoWX63oyYF3mVH0cvEI52bX8NpWlTcBvkkmCABkMAuv3z0+h
8At0Qkjl9OiPjMI/Gi/EQYa5HfaYvjQY4oxZ3duLijvmFhdfGd0xrmPulSvdZwomNrTW1aITmZbp
CwZn//tczzkwwbVVrdvcXirCkpgAuMJ0LT+3elrMcs5no20J/eF/JHhaySxNupZs1d9zjKWp2n7e
AphawspK9gru+cqtXEvTGQCMpcm4NDVL3ozg8a6OyVdp+Onq1cmTjp4pKGxeX9sE3QRXRmZeefWp
HgxtGxrXfg0dKP6qJUWGkx0PNEvs1e4HCDhumKVXGGCrWcJgGeJ5UyZvke3RqJ0CrkgA/DgdRYkb
75N5qKQahrx5MN8tWcaloYs/uOfIuEmAlqIGwKd+LmzY0NT8fnleXl727HXtXUeOdIPPtf1TMNcu
ryImUDhFhi0UjnLnFycYpbC0SWFNo++W0Pc3lJY2b8m777775l/tfAoFB2xl6RTAS8j7UsGLnpbx
qqXEdDzALnmCvW1nJk8mcCdfnTx5DlK4YUNzw/tbyrJbVh+pa+vqamuqad52oKTl8iGHorC5HRbX
kpqlFBmO8x7PEjp8mQzYdDwYS++ymiXmhS8RREOG+wNckQSYyr4jdwK+eXA7JfKqZYTxqkVQlMy8
MRfbN04m4eqkyZMePopKq7G59cOCnaPer6tra6trAmdrz84te46PzXAY86lTWTpFaUXZjLF3NAL4
qxQZfuGugN+V2aSsZ422NSgMivsFklW/FLaj3+swlRbY4RIy4uFkbw/xbWLXxUmTJiN5J0+aPAc6
DwdaGxs2rB21pra5trautrFi+76CKXuGnj5f7jQB02FaA/DTVIaNNw+oxhTWGX6Zvsf9ne4h9Un6
A/xPO1cXFsC/w9Lkjb0JmA7iDeW9JfY6bfaZ9mKgLWCeNGnSOELhmvWNdXXrG5qbmlqrat8+MOXA
kDN13bM8GQpdm9zvAECKDNvZ7IxP0DxypWWhsMbtcP8UrroLYIvjkaq0ZA54Lp9rmebx/wcdD6fI
pzy4fUOOHB03iYXRPSjDNRsgtLY2rMeZPTO3jOzteaPp3y0ep8Im0yHgiiqrL01ZOqHzILDO8AqN
Ufhu3UMtdcTDpLBkDOKlelrzVpCwdCF9q/HxwoV205feQSgMZqlkhGGWyLIdl2fl2a6zDPG4cSbg
9Ruqaj4cNWVn4dCj3We6Tw72ZSgKXVN01wGABKXFZoxBZxhLMpSW1p8Mp4xLswGAf8rmlAdOYe5p
Pa4LZH6UpsU/Yy1G1jahp0WVVhqZ4xEgdpizNNpi36yeo3MmAeRxk8bN7TkFLF3V2Ni4oarqjbd/
3nJgyKnuo+OOd92DczW5BPczEJ/6Mo13hjXkCYsMczusJ7wuTXI8DKUlJFG4glCYvs2Q6TzIaGLn
gQ7xqNS1BJbOGWGYJSbFnpbj7UBi+BuHFJ5Y2AqAK6qaX53YMmXkmfbu45PmtF8sxFUxjCsAQbId
1lK1tEY7w9TD7ceX1pK6hyDD0WQZXgJONR2mfSYBcJUBmFiAlCEeVFp8ID4wNDaHUZi+zQfTtOdk
91wA+8s4ytKt0IIb1uyZObOwt6f91JzJk08dmZZNlraJfKY+N0sCn0rKZNiitCQ+vhqVZYDyOR07
1jRDSzMKa8LnvL5WCi9mWoiovoqqZayrUGEMADypKwID/FICYOwt8enD6Hj8BzsPBksDbIe7rLfr
zEakb0dHD/rSwM2fTikvmHax+xR6YXPaTxew6R0pdvhu49LL+SyehXEy4Y68GaqoekdnI25/46K4
Kx7/KFVp0bkbOEwbpX3qp/iciRW6Tp3Nl3W+9kWnbx6eiBtTD8kwrYf2lgIJZgkn9nqdnjEXuzsQ
77iOnrNTClobtv08c8qss91HfyEO9qkjQ3yZDkmwAE6yw4TCCe+WFvCxts/nP73g6QXL2HvTxSv+
5znGkIzlK19k86ATXpeKdmrTFvzIJoov1dkkmSdtL1L/6hmdjidKVIYrOIUlPhDvoZNLA2bnAafD
4pCc15O9o/vi3I65czs6us9MKVg3u3zKnh+6j/xw9ScIVyd1nd3pcSYQWEzqDy/nAwAWljam9RLV
xTiyqoJN6QJD9nlVQkiww3yeeRVL/vx0TViSEFP1os5JlsTSSOGNbII4aOkSNl/aEqAZCk53nQX6
dpw9cupAS0lO4aWe9u8m//QIAXy0ZyT4HCZgKdm1THy39BZjaXNOYEVF1Vs6G+7h4QPNMocuFTB/
SWM0mCYnjWMunseWt4n2RArzMS22yMNgab6ClgxQZ/qG9PQAfZHChTMLHjjb/f4vPz3yCCK++kv7
sKDbYpJEoT9PyxymTQUM4S2N6SgWKmUhYdkKBWz0lmQ7fznKwit6VHs9IeYt3aBXstJKHAAo+Y+a
YJZoN9GzE7wPBnjk2SPtPwDcRwjiyd1gkrjGMiQ/dcQjwQ4DzRNZ+h09Ed/yuF0zZvm/RYRyVzxh
AMBmnQpWSdZo/jOBRXQ++VxOssMC09I4i0exTnmwIs7MG3yu+/zZEyfaz4w+13bkzH2P0HDf1R+6
LvkTCIxtynrlyzTyRroCX4g/AZxbYQJeYKUwsrTM1Bq5XBLF6bRfMTSohSooS39CsiPrlj6wPP6J
nriSqaLqY00S6XATNUsVxrol5njQzgO1w3zaEl3tR5d5uIO97WfOd5zu6m5vv3ji7COP/EpJPKn9
9GwyOyuhhQS6qOgZnU1peFnXuZvBBt2+iCeMpG9Fh9pg6iULNVykOp3msuwx8vM4AqY6uRLgKdpL
xtMLyKosSTOX9vw1ai7TlNlkiBcSlBZbiudinpaDOx4SWQOIy2zBNJ04e6K97eTpEyd+AcAE8dXv
2odkuxWLwFPgTy/6fP/ni3YL4meL9n/++f4PNO0vizC8jjFwa9dT+sIndu3atZ+GRZ/hxHftGbrQ
7qvp+PYeclsBjbN4vj5v/679X+36RJNkbfei/V99tWgB1UUv/pWwxNanuLjqSz8mqm/JS9bV5bL2
4qL9+z/fv0yTLJ4Wcy25HXYIiQtzFW+Wf0R7z4kTgPbEifNAYSDxr4/89Ev7mZVu2kvCifASX81B
13OSef5sYSdO9Mep/mx9qKYIOlv1SS7J85q44ssXl07XGXUkTVjx5TxdFHgSaAP6DMOnzXvxgxcX
Coa0Kro+ffcHH6wQdSu/CaxsQ4uBDM+xKC2yBMCRtOhXUVx5sy+2UbgnThxnLP3Tdz0j2cQdka5z
NtLb6YJduyKzlbuyXSILf8liXjLKagncoOEqCEHh8gHmViNre3C9B0sisdUieFsiyyUs1ZRkAZdH
CIkqhRSuGIuKkaXnqJZxaRWX4ml8hQ3zjxVvpn9aOzI1hrO//koo/Etbb7nRayBry5JWvQu/c2XG
mDU2wPzXwJa0yeZyab6rm9xfQdYoKsOcwgFz+nBC2UDilWfbLiJ9T5z44VdC4avt58bQ+aRk/b6U
XA7bNMBYvZR4JRpLuyzCY+5lYV3SlLwMXaLLOclKXnpIKJBut2EpVhHpEmiaKaOwh2tptjLNblnz
LRIp9szqaUe4pwEw6qyffmi7FiAmSbBUkZyTpTqEu0AXaRpdAA1X5A5NSxb6SDwxywA77ZRTNJKa
MphGJZjXROAC+aPGgk70kWAuHqfRP5r587VDImVpvvYQPa0RaoodJpVRnFnlvW3niN7696+I+Or2
k4VWk2QzU1+/cePGhQsX6m/U29Mv1F8nu6XcvHHDIeTXX8ArSRMPH/pt7wyysCcT0ip0Y5z6G3Ab
OUW5UX8jnyh9WYt2/nao3txvRUvf+9tvnTI8er2+/sKFGzfq6+uv4zqn/M5Dv3VGCXbM8kJ9fTpg
FGRIBKmgMmmCBbCfvXkoYZ2HBDajrO/07DlZd/r0idOnzyLg+97rGpKd5WW9TpEtJKRXtyJ9RUXF
fXMjpdreSLioE7pq2uXY+dvxGx3hSzI4CTdKiyKR2JVViKM0VnS+E7hA0jojRZHLOEVMOxQpih3E
V6qSvvdSJBIqupzPytFu90ZCkcidTj3/WrgIQriouOhavqbdvlYEj484hIveLoWKw8XFxb3V6YJw
szhcFC7uK+6LbNbIcnsHk+E0Mk+Ls7RFSbM1r9AawWttR05DICz9S9eZAlxWylfEynwIDz6lob5Q
SIXPJb0z0hcqRWt4ORT5TT/cEbok2/XDxXBPVcOxarDxOyDxZuRFrTrUp87CVYvaMYi7hNKpXS9W
w2okHLtMllNL2u0YbhEVDnVckDvIjl99cNmRph+MhUj8eUR8Bx7Hm7Fb+drNK+FHaWUGU9NG7TBb
1YJ2eCOdxYOBTPThZlHJcI+5WHuSAf7pvSOz8jLoyxWynJus8yc6RpRKix6dNfjYscHHDuqdoXBf
7LYQBcBFh+IAeERUSO8NhXtX3b4c6Yv9pktQu3BvOmSQ1hsOhy6DEGs3jwOSyA1NVLARRtzeDIj3
Ek/JAY8e23v7Wp96S958bPBlIN6xwYOrxc5YX+jOwVXX1HDHdV3cAYk2Dx5bFI4djN8sDo2GJIMH
HztEZBpYesJGPl/awVjakGHZVKLoYAZ2tLcTwI/c90Pdv1sMJ5qqaGM/BmlaKHw4jmrpRx1Yuk/t
dYnCMTXyG7B06Fo6UCPcex18jupYrFoXhoTCRbFDuqQfigG5LmuCoB9SgQljq3RFivaqkRvxeLWq
roojP94oCl8T9Pj145dW5YMPkt8bupIeh2Iuq6FSe1xPvxRWN+vSjlDRDch/sxoaG3cVh3qjP2o/
ookn1aOjlnQAIA3fHj7KFkzj4v+E7VkUl7vgbN3J0xd/+PW+nz7sHpzHu8G44NkmWTYouBWKdMZB
49oUbS+wYDi2WQdSRQ7Fb5wP9XqFUjVyMA7PXF/V6ZWkUqCmekyXodLhvsgQyEwHjl41Wi3F4b3D
BzfnS/qqUGwVmRZyIxIefR3U+3VJx10ggCmKbwqKMON4X6RTiyrxQ5HwNQUoXLRXyNc6Q6GhAlI4
HVdxilbXchpfTptDHA8v3YsqyUpKDnferO6uixfPgI/V1mt2g8miX9MoifZbofDtC4cvoPb95nx4
2LBwcX2cUBhY+pqUPhoIABTV4xAE6ZJa/HDo+E09bXSot0+9bEMYod780lDHDQ2dSegaSCNCkW9w
mYqg9AL/QzvF6e4AaaPDx2+CugM+uicfWkADFdVRLwxFCgvx25FQqX7zSmj0IbAah2+aZsl4Xeoy
FluynRoS9yySXO7y43XdJ0/d95/tJ8fwNSwouzabzdxjRrSjWIL6LLokg74NHbsdC10G+iHg86ER
2OZAFvn27dsHD95WhDvqlX+FY7fjt9W+f/WpY22Kjs/EV6nqQV0Rcb8PfXMsdE0mtlg7GCkKxSI7
VqWh/dGgaYpngCr/TQ2XEpudfy1UdFgYESq6fbjzt9HAWiDD4TDq8ki1bqWwn8kwe3vI3RwhtWPc
U9dz6qfvunb4Mx1mv5/tQsEBUy2tqiNkvbMoNFbsBRavVkFDdYLSEq4Xh0cD4GuxWEw9ng+AOw5d
Uy//eFm9c6gIKKyAjoa26SwKl9Kdx+K/RfrOf8P6CAKYJRVkoLceECMvXLmpKTrQcgh947kjFNmr
gdKKFIVVUB439YziMK3MsTitLwWcy/bxALM0h9phZOmkTakkJc1d3lvXdeZq2xlzZJZocqSwwF1v
pTRUdOzgmFV7Dkp6ZzhUCjUOlR4DwERLIx8W1wvinVgxsGc+aJjIzcHqlb1X1M03IqGxujjjOKDQ
5UvI0zj/49D5vshBnGBNqqAph6p7Qb+PRScExOAKtJ1+CFpHZBTuOAyA+8BE9YXv1GvIT32bV61a
NebPgoXCxpL4HLqPB6l76hZeipLhKzxde+p9OjLLNpwAtWyjm8vwHdXuhCKoJfUfUbpCpYIwFjRx
HwIuCu+QJCD4IV28fv3ww+rodOFOqOg6uBzXwrEbAHiWFv9GDV8pLR3ycJ8Kqg3AdIQjq+J2tvGJ
bgOxlleBOboOEj4DlZYma53nw6PTBOgt1ReFr7hQaVXfHhtSq3UF7HDoeD5dZM5leEJK58HJttbD
nWVsZJccSeAOZu6Orjfqzm6xjswSEtPdnmky1NIa7ttsB8DqWFGHCoX6ACWYpUsKOF2xY3FBiKeh
AkXA9cK1UDjUK3QSwNUqOhMqHEvBKQOmiP0LTArZjEi6fvvy7bgs6JeAc4HowCxXZoC1yh8WjtwG
lo2vioVuAfOEQWndKOrruK4JmVDIDLpjtUHhjWzUUnIxs+Q19joUZbb7Naex01NwZn33LDZvluyy
glsE4ZFs0MAAh/dKaWnp+fmgtACwpAGIPrTDRaB/9d9ifUW3AUG1GhrtALeo6DCCVDfHD50PX9bT
Hg6Fh+0Yce0aKL4Len0v2Ob8tLQ0BTdiAhOuXrmu652ojEGIEfDNH0U7mPRw7+Eftb1X+sAlVTBL
AcoMgXN1HezwTQXqksZqbO0euqzdQ+IzkT1E7KYKlhxZvrEX/x3g3WCR7KKDG3zbyAbXdAuKW6G+
h4cPGzZsdKkASqsUDeZosLHoaYHUivJYNRy5NAuoGn44DQB3HI53xtTI4fhe0HBoSu/ISn4U5AAq
XwotNXxY77DR1Tq2fBr4YFfGXr4CnhZuX0NZGmoBvllfX2kp6KcR6YIyNNxxWP+xHkh8WL8JJUNV
eoePXkXUNB21nOY31w9v5Du1MBtLdz8y9JYzK9AxJsPFh94lG9+jHGnM3l/tUIn3GlJHC3tV9RYk
0ME0gQx3nlcf9op62i3iEReNUK+kCyPU2GEtv/ryZtBwMbVUP0a9KgnslHpJ3EHyUUPgmmCHVt/b
QS+vHIYGEGZcUQEwWq7O4yr60mrvdcAP7lmnDu67qo7VXUUkAwiDNYn60hMe5QumrZse2LkzTRhW
4vvgKYrD+Vu9kzjRNrblux3JawMJIxu3w1Of7rhVequ0tPTOZSH7zp1q7BMply9dAhm+decyaH89
ffO1K6OvHdp76bIiVI8orRdwuMauXbhzabO4b9qtw9grFjJv3Rk7o/rOLcyp9NJmjXQP9evVvVeu
DKu+TgZi08deGjuDtLJ+s/ra6CsjqtMgmVC9o/QGqLIbt4aUXo+OvVN6B3O4c5B2m50+Y4U4biDG
X4jT7cPI3j+AGf+YHSR7tyqs04DRNrqNHdFsRG2xfUaZjRbYNnEa3d2HdnwFXUq7qegCfSkfpeIj
Gi9pSR4i3dvcRt09Yys6TcjPuJmmU/hkQzeqXDQt/+YMRaOD0XRzLIF4i3Yy6gNkMVzL8UBhH53F
k+UbohaN97kMpWUjW8PgppRsRzewshwvY3m64z9UzEbpjDWh60fozi3mbm2m3YbcNE2gWxsSZrLu
2ikZwBOHq1iB5FHBLiZth4htygdGeB/dulsi/xWcuaMeVR/wkUE8b5ZnZCzyqz9LkAw1ZaMGR7AJ
lkEusyi6ZyPpP9BtomRjs7C7BDvd8Y50ONjwQiJike5I0//TRF9IfGMqhsvQMMmt01/ImvprODTS
k4mrFbwZnomRyOSZPsV4jO2CZksYkkzYW9LsYwjUOEmJe3YKyWlxz0yaY0qCpIjkE7qJmiSY2yGS
7YrsJMr2O40smDsOKr6ZV9XIxKwsBAxaq3y0OncPfSNuMIadjjpL1vKTeY2wIdu0EHc8FRLuWM4E
tvWlYIn8r1ThCG2yaKJF3SLKWCLOKeRFCrz1RQvhJeOeloXbeIwrR8cJAbt9I2NFV2eaQwCUcnzM
WbAn0I5RDHWXKLKdRwW2c5LYnwCazY17HIpW0HeHbWdMwcoSJLYPG4Fmo7vpiSLvkaNevJtAQMEO
z8yrIfVBT5aDzLJSMjwtxercB3O5ZSLbnFLHQxJ5b4JzMduVFLcvJEMF/D+S0OLNYpKqz3dzNTcx
vou8JrQSS2WzGztKMwz4D09oibT7Yrd0ecwmZxvHej05D24MFW/BzcLREigOt2ePqm580O/LkDgz
GWQlu2fTf7hip5d4YadMSRQy+1cR9NrOjEvSUaD/JYXuds02ybbz/w5j/Vcx9GPWmnzo3u6i3Tiy
fV3tIpc5rJPAmgh3+yZVJmXZlQEe/4Mbw+ooT5aTjAyjI+X2PRALz3lgit+XlY7/64SYIdn43ywK
2TH9biE/Hz/wS//yvTTgvuVevMonu5uTm4rC9mPHp/B+1KvgbXIOifLpg94o/fHS7c/TFYcXsyHP
9BMkWlXy71loPaMiT+h0+nKmPDA3pA7BETzWcvhPAHKmqaFHr46a4n/I5/H4fOTjecjjecj3ED33
+eiNh/IgxUO437zH99BDZAP67NyBfv9AujV+yaBBU9nG9bhbvn8gxsMBEuDpQONIfjHVQJpk0CA/
PpIziGbAvzSUQbZwx4874ecOzM3GMnHXew+tKKssVBdPSPCxg8+/ZdTkR0Pq0BIPDrcybkPEJWNj
kb6NVx8cf//En41wgBwn8uOBiQcmTjxAIw7AKZxgTL/hZ3bA1HjgF/TGAXYj9ZHEcD987k9JwbPD
jA4c+JlXeOLPlqqzqPEPXp0DLvy0Eo+T7BAvUhIrzgxP7p5xMaDy3I1z/ldhIwQ4ztlIn/vvT2/s
J+XGuyce97+rzpxJiZePhqEXMW5PLtku3dQWSGO3p3zUcOxiYMckpJLOhnkwQ3JcKCXF//sQYkde
l5B5GQkZd8lJKPLwyJmeJLz4rwC8ziy3p+TAyCH/ueeeeyHgv3u59156dq8lJF5Z4i13h9M/M+UI
cof+hxqehh/ZDUsM/w5Pzf+uMWaew613/zNk5M8lHneGU6F4Dcz4btThcoOQ5+aU3DVMLSnBu+QL
oYQmxaOf/dJj0HgC0vBk+ENu5JRBRjlBGhs08sOfnJIAeYZe5/CSyJdmxrPLSXiqZCpLQOJzctgp
xOaC7srKcHgpXpvFBuJoncOZkZXlAdhuPNDgzvP0F9zsmxTVb0y/N9zshJ663WamxlNmHdzufgtx
m8+5zSqxB8mpOysrw+klHXmrpWfn9B+IOR1Oa0hzOZ0Ol8Pl7CdAfEpcmgtzwHiHNV0/zzuSr1xO
B00H6dNYXg7zvsOSlyO14P6DA10AUUz5ByPM5xG5n2G16vxgue7vSuL/PM6MTslNUlLyN/Pg/2bO
TGfNkqdMrs/dqsOu6ISIRJipyFkaw+sXJOriCRY/VTBTWDspLL1lAID2hBNGBASjuyQIZgT5tyLU
1ZTYf60TjFEFWhodXjIe4VH8SrB60mZsArb/C9CuEtqqFCThAAAAAElFTkSuQmCC
EOF_MIZOU1984_ICON

if command -v python3 >/dev/null 2>&1; then
  python3 -c 'import base64; data = open("/tmp/mizou1984_icon.b64", "r").read().replace("\n", ""); open("/usr/lib/enigma2/python/Plugins/Extensions/Mizou1984Store/plugin.png", "wb").write(base64.b64decode(data))'
elif command -v python >/dev/null 2>&1; then
  python -c 'import base64; data = open("/tmp/mizou1984_icon.b64", "r").read().replace("\n", ""); open("/usr/lib/enigma2/python/Plugins/Extensions/Mizou1984Store/plugin.png", "wb").write(base64.b64decode(data))'
else
  base64 -d /tmp/mizou1984_icon.b64 > "$PLUGIN_DIR/plugin.png" 2>/dev/null || true
fi
rm -f /tmp/mizou1984_icon.b64

cat << 'EOF_MIZOU1984_PY' > "$PLUGIN_DIR/plugin.py"
# -*- coding: utf-8 -*-
# ==============================================================================
# mizou1984 E2 Store — Exclusive Edition by mizou1984 (v6.4.0)
# Embedded Twisted Web Control Panel + On-Screen QR Code (Port 8899)
# Phone-to-Box IPTV & OSCam Injector + Live Compatibility Badges + Lcd4linux
# Full Uninstall Manager + AI Crash Doctor + Deep Orphan Cleaner + 10 Themes
# Compatible with: OpenATV, OpenPLi, OpenBH, Egami, PurE2, OpenSPA, VTi, DreamOS
# Python Support: Python 2.7 & Python 3.x (3.9 -> 3.14+)
# ==============================================================================

from __future__ import print_function
import hmac
import json
import os
import platform
import re
import socket
import ssl
import struct
import subprocess
import sys
import threading
import time
import zlib

try:
    from urllib.request import urlopen, Request
    from urllib.parse import quote as url_quote, unquote as url_unquote, parse_qs as url_parse_qs
except ImportError:
    from urllib2 import urlopen, Request
    from urllib import quote as url_quote, unquote as url_unquote
    from urlparse import parse_qs as url_parse_qs

from Plugins.Plugin import PluginDescriptor
from Screens.Screen import Screen
from Screens.MessageBox import MessageBox
from Screens.ChoiceBox import ChoiceBox
from Screens.Console import Console
from Components.ActionMap import ActionMap
from Components.MenuList import MenuList
from Components.Label import Label
try:
    from Components.PluginComponent import plugins as e2_plugins
    from Tools.Directories import resolveFilename, SCOPE_PLUGINS
except Exception:
    e2_plugins = None
    resolveFilename = None
    SCOPE_PLUGINS = None
try:
    from Components.ScrollLabel import ScrollLabel
except Exception:
    ScrollLabel = Label
try:
    from Components.Pixmap import Pixmap
except Exception:
    Pixmap = Label
try:
    from Components.Sources.StaticText import StaticText
except Exception:
    StaticText = None
try:
    from enigma import getDesktop, eTimer, eConsoleAppContainer
except Exception:
    from enigma import getDesktop, eTimer
    eConsoleAppContainer = None

PLUGIN_VERSION = "6.4.0"
BRAND_MARK = "mizou1984 Exclusive"
UPDATE_FEED_BASE = "https://raw.githubusercontent.com/mizouh1984/E2Store/main"

DEFAULT_LANG = "en"
DEFAULT_THEME = "midnight_cyan"
DEFAULT_LAYOUT = "fhd_grid_tv"

IS_DREAMOS = os.path.exists("/var/lib/dpkg/status")
DESKTOP_WIDTH = getDesktop(0).size().width()
PLUGIN_DIR = "/usr/lib/enigma2/python/Plugins/Extensions/Mizou1984Store"
STATE_DIR = "/etc/mizou1984_store"
INSTALLED_FILE = os.path.join(STATE_DIR, "installed.list")
SETTINGS_FILE = os.path.join(STATE_DIR, "settings.json")
COMPAT_CACHE_FILE = os.path.join(STATE_DIR, "compatibility.json")
LOCAL_VOTES_FILE = os.path.join(STATE_DIR, "local_votes.json")
WEB_QR_PNG_PATH = "/tmp/mizou1984_web_qr.png"
WEB_REMOTE_PORT = 8899
AUTO_UPDATER_BIN = os.path.join(PLUGIN_DIR, "auto_updater.sh")
AUTO_SCHEDULE = "0 4 * * *"

PROTECTED_SKIN_DIRS = set([
    "skin_default",
    "display",
    "countries",
    "rc_models",
    "keymaps",
    "po",
    "defaults",
    "vfd_icons",
    "spinner",
    "icons",
    "menu",
    "buttons",
    "extensions",
    "picon",
])

SOFTCAM_KEYWORDS = (
    "softcam",
    "oscam",
    "ncam",
    "cccam",
    "gcam",
    "powercam",
    "revcam",
    "ultracam",
    "mgcamd",
    "wicardd",
    "doscam",
    "gbox",
    "rqcamd",
    "scam",
    "emu",
)

PANEL_LANGUAGES = [
    ("en", "English"),
    ("fr", "Français"),
    ("tr", "Türkçe"),
    ("ar", "العربية"),
    ("es", "Español"),
    ("de", "Deutsch"),
]

PANEL_THEMES = {
    "midnight_cyan": {
        "name": "Midnight Cyan",
        "bg": "#070d19",
        "bar": "#0f172a",
        "panel": "#111827",
        "border": "#1e293b",
        "accent": "#0284c7",
        "accent_light": "#38bdf8",
        "text": "#f8fafc",
        "muted": "#94a3b8",
    },
    "emerald_matrix": {
        "name": "Emerald Matrix",
        "bg": "#04120d",
        "bar": "#082017",
        "panel": "#0c291f",
        "border": "#144333",
        "accent": "#059669",
        "accent_light": "#34d399",
        "text": "#ecfdf5",
        "muted": "#86efac",
    },
    "crimson_sport": {
        "name": "Crimson Sport",
        "bg": "#14070a",
        "bar": "#230b10",
        "panel": "#1c0d11",
        "border": "#3f1822",
        "accent": "#dc2626",
        "accent_light": "#f87171",
        "text": "#fef2f2",
        "muted": "#fca5a5",
    },
    "royal_gold": {
        "name": "Royal Gold",
        "bg": "#0f0c06",
        "bar": "#1d170c",
        "panel": "#171209",
        "border": "#3a2e18",
        "accent": "#d97706",
        "accent_light": "#fbbf24",
        "text": "#fffbeb",
        "muted": "#fcd34d",
    },
    "violet_neon": {
        "name": "Violet Neon",
        "bg": "#0b0717",
        "bar": "#160e2d",
        "panel": "#130c25",
        "border": "#2e1d57",
        "accent": "#7c3aed",
        "accent_light": "#c084fc",
        "text": "#faf5ff",
        "muted": "#d8b4fe",
    },
    "arctic_slate": {
        "name": "Arctic Blue Steel",
        "bg": "#09111e",
        "bar": "#132038",
        "panel": "#101c30",
        "border": "#223557",
        "accent": "#2563eb",
        "accent_light": "#60a5fa",
        "text": "#f0f9ff",
        "muted": "#93c5fd",
    },
    "obsidian_copper": {
        "name": "Obsidian Copper",
        "bg": "#0c0a09",
        "bar": "#171311",
        "panel": "#1f1916",
        "border": "#3a2d26",
        "accent": "#ea580c",
        "accent_light": "#fb923c",
        "text": "#fafaf9",
        "muted": "#d6c5b9",
    },
    "nordic_teal": {
        "name": "Nordic Frost Teal",
        "bg": "#051114",
        "bar": "#0a1e24",
        "panel": "#0e2830",
        "border": "#194450",
        "accent": "#0d9488",
        "accent_light": "#2dd4bf",
        "text": "#f0fdfa",
        "muted": "#99d5cf",
    },
    "rose_velvet": {
        "name": "Velvet Magenta Rose",
        "bg": "#130710",
        "bar": "#210d1c",
        "panel": "#1b0b17",
        "border": "#421c38",
        "accent": "#e11d48",
        "accent_light": "#fb7185",
        "text": "#fff1f2",
        "muted": "#f4b6c2",
    },
    "carbon_lime": {
        "name": "Carbon Electric Lime",
        "bg": "#090d08",
        "bar": "#121a10",
        "panel": "#162114",
        "border": "#2c4028",
        "accent": "#65a30d",
        "accent_light": "#a3e635",
        "text": "#f7fee7",
        "muted": "#bef264",
    },
}

PANEL_THEME_ORDER = [
    "midnight_cyan",
    "emerald_matrix",
    "crimson_sport",
    "royal_gold",
    "violet_neon",
    "arctic_slate",
    "obsidian_copper",
    "nordic_teal",
    "rose_velvet",
    "carbon_lime",
]

PANEL_LAYOUTS = [
    ("fhd_grid_tv", "Full-HD Grid + Mini-TV (Icons & Live Telemetry)"),
    ("aurora_dock", "Aurora Studio Dock (Modern Sidebar + Top Hero)"),
    ("classic_split", "Classic Split (List Left / Details Right)"),
    ("mirror_split", "Mirror Split (Details Left / List Right)"),
    ("cinema_wide", "Cinema Wide (Full-Width List + Bottom Bar)"),
]

TRANSLATIONS = {
    "en": {
        "store_categories": "Store Categories (%d Plugins)",
        "plugins_in_cat": "Plugins in Category (%d)",
        "exit": "Exit",
        "back": "Back",
        "open_cat": "Open",
        "install": "Install Latest",
        "remove": "Remove Item",
        "auto_update": "Auto-Update",
        "update_store": "Update Store",
        "menu_btn": "MENU: Settings",
        "cat_overview": "CATEGORY OVERVIEW",
        "plugin_details": "PLUGIN DETAILS  |  AUTO-SOURCE",
        "uninstall_kicker": "UNINSTALL MANAGER  |  REMOVE FROM BOX",
        "hint_main": "OK: Open / Install  |  MENU: Remove / Lang / Theme / Skin",
        "hint_uninstall": "OK / GREEN: Remove Selected  |  RED: Back",
        "cloud_synced": "Cloud Synced",
        "direct_sources": "Direct Official Sources",
        "plugins_avail": "Plugins Available: %d",
        "source_mode": "Source Mode: Direct Upstream Auto-Update",
        "compat": "Compatibility: All OE2.0 & DreamOS Images",
        "dev_label": "Developer: %s",
        "ver_size": "Version: v%s   |   Size: %s",
        "fmt_label": "Format: %s",
        "status_line": "Edition: %s v%s\nAuto-Update: Active (%s)\nTheme: %s | Lang: %s",
        "cat_all": "All Plugins — Direct Official Sources",
        "cat_panels": "Panels & Addon Stores (AJPanel / Lululla / ElieSat / Ciefp...)",
        "cat_plugins_hub": "Plugins Collection (SkyBlue Display, HbbTV, Acherone, ESChColor, Quran mizouh...)",
        "cat_images": "Enigma2 Images (TeamBlue / SatDreamGR / Dream-Elite / EGAMI / OpenATV / OpenPLi...)",
        "cat_multiboot": "MultiBoot (NeoBoot 9 Editions / BarryAllen / EGAMI Boot / OpenMultiboot)",
        "cat_channels": "Channel Lists (Ciefp / Morph883 / Vhannibal / MOHAMED_OS / Novaler)",
        "cat_bootlogos": "Bootlogos 4K (BootLogoSwapper / ElieSat / Sports / Nature / Ramadan)",
        "cat_backup": "Backup & Ready Tested Backups (SuperBackupImages / OpenATV / EGAMI / PurE2 / Full)",
        "cat_softcams": "Softcams, BISS & Keys (Ciefp OSCam Editor / BissFeedAutoKey / SoftCam Updater...)",
        "cat_iptv": "IPTV & Stalker Players (ES IPTV / HasBahCa / JediMakerXtream / XCplugin / XStreamity...)",
        "cat_sports_media": "Sports & Live Scores (FootOnsat / SkyBlue Football Events / Live Score / E2iPlayer)",
        "cat_epg_subtitles": "Subtitles & EPG Packs (EPGImport, EPGTranslator, SubSupport Pro, Translate AI...)",
        "cat_skins": "FullHD & 4K Skins (Luka-FHD, Maxy Pro FHD, HD Glass 17, KravenHD, Fury-FHD...)",
        "cat_system_tools": "System Tools (Mount Manager, E2 Doctor, Dish Pointer, WireGuard VPN...)",
        "cat_picons_feeds": "Picons & Feeds (E2Picons, ciefp, Ch Logo, Raed Black/White)",
        "cat_doctor": "Plugin Health Scanner & Auto-Repair (Scan & Fix All Plugins)",
        "cat_doctor_desc": "Full device scan of EVERY installed plugin on your receiver: shows Broken, Stopped (with exact reason), or Healthy status, and auto-repairs missing files, Python dependencies, permissions, or broken installs.",
        "doctor_kicker": "PLUGIN HEALTH SCANNER  |  AUTO-REPAIR",
        "doctor_title": "Device Plugin Scan — Broken: %d | Stopped: %d | Healthy: %d",
        "doctor_repair": "Repair Selected",
        "doctor_repair_all": "Repair ALL",
        "doctor_hint": "OK / GREEN: Repair Selected  |  YELLOW: Repair ALL Issues  |  RED: Back",
        "d_healthy": "HEALTHY",
        "d_stopped": "STOPPED",
        "d_broken": "BROKEN",
        "d_empty": "No installed plugins found in Enigma2 plugin folders.",
        "d_confirm_one": "Run Auto-Repair for plugin:\n\n%s\nStatus: %s\nCause: %s\nFix: %s\n\nProceed with automatic repair?",
        "d_confirm_all": "Found %d plugin(s) with issues (%d Broken, %d Stopped).\n\nRun Full Auto-Repair for ALL detected issues now?",
        "d_all_ok": "All %d installed plugins on your receiver are HEALTHY! No repairs needed.",
        "cat_uninstall": "Uninstall Manager (Remove Plugins / Emus / Skins / Folders)",
        "cat_uninstall_desc": "Safely delete ANY installed plugin, softcam/emu (OSCam, NCam, CCcam...), skin, package, or manual folder directly from your receiver.",
        "uninstall_title": "Uninstall Manager — Select Category to Clean",
        "uninstall_list_title": "Installed Items on Receiver (%d)",
        "u_all": "All Installed Plugins, Emus, Skins & Folders",
        "u_plugins": "Installed Plugins & Extensions",
        "u_softcams": "Installed Softcams & Emus (OSCam / NCam / CCcam / GCam...)",
        "u_skins": "Installed Skins (FHD / 4K)",
        "u_other": "Other Installed Packages (Feeds / Tools / Libraries)",
        "u_manual": "Manual Folders & Binaries (/Extensions, /skins, /usr/bin)",
        "u_empty": "No removable items found in this category.",
        "u_confirm": "Are you sure you want to permanently remove:\n\n%s\nType: %s\nTarget: %s\n\nThis action cannot be undone.",
        "u_console_title": "mizou1984 Uninstaller — Removing %s",
        "u_type_pkg": "System Package (%s)",
        "u_type_dir": "Plugin / Skin Folder",
        "u_type_bin": "Softcam / Emu Binary",
        "menu_title": "mizou1984 Panel Settings & System Tools",
        "m_doctor": "1. Plugin Health Scanner & Auto-Repair",
        "m_uninstall": "2. Uninstall Manager (Remove Plugins / Emus / Skins)",
        "m_quick_filter": "3. Quick Filter / Jump (A-Z / Skins / IPTV / Quran)",
        "m_ram_boost": "4. RAM & Cache Booster (Free Memory Now)",
        "m_clean_junk": "5. Clean Temp, Junk & Crash Logs (Free Flash)",
        "m_lang": "6. Panel Language  [%s]",
        "m_theme": "7. Panel Color Theme  [%s]",
        "m_layout": "8. Panel Skin Layout  [%s]",
        "m_update": "9. Check Store Update",
        "m_upgrade": "10. System Feed Upgrade (opkg / apt)",
        "m_restart_gui": "11. Restart Enigma2 GUI",
        "m_about": "12. About mizou1984 Store",
        "choose_lang": "Select Panel Language",
        "choose_theme": "Select Panel Color Theme (Instant Apply)",
        "choose_layout": "Select Panel Skin Layout (Instant Apply)",
        "choose_filter": "Quick Filter — Jump to Plugins",
        "filter_title": "Filtered: %s (%d)",
        "restart_confirm": "Restart Enigma2 GUI now?\n\nActive recordings may be interrupted briefly.",
        "up_to_date": "mizou1984 Store v%s is up to date.",
        "unreachable": "Could not reach update server.\nPlease check your internet connection.",
        "upd_avail": "New mizou1984 Store update v%s is available!",
        "whats_new": "What's New in v%s:",
        "upd_ask": "Do you want to update now?",
        "flash_free_lbl": "Flash: %.1f MB",
        "flash_low_lbl": "LOW FLASH: %.1f MB!",
        "ram_free_lbl": "RAM: %.0f MB",
        "flash_low_warn": "WARNING: Low Internal Flash Space!\n\nFree Flash: %.1f MB  (Recommended minimum: %d MB)\nTarget: %s\n\nInstalling now may fill your receiver flash and cause a freeze or crash.\nDo you still want to continue?",
        "ver_live_tag": "LIVE",
        "hub_home_title": "mizou1984 Executive Hub (%d Verified Plugins)",
        "hub_addons": "01. Addons, Softcams & IPTV Hub",
        "hub_addons_desc": "Panels & Stores, Plugins Library, Softcams & BISS Keys, IPTV & Stalker Players, Sports & Live Scores, Subtitles & EPG Packs.",
        "hub_visuals": "02. Skins, Channels, Picons & Bootlogos",
        "hub_visuals_desc": "FullHD & 4K Skins (Luka, Maxy, HD Glass 17, Kraven, Fury), Channel Lists (Ciefp, Morph883, Vhannibal), Picons & 4K Bootlogos.",
        "hub_system": "03. Images, MultiBoot, Backup & Tools",
        "hub_system_desc": "Live Official Enigma2 Images, MultiBoot (NeoBoot 9x, BarryAllen, EGAMI Boot), Ready Tested Backups & System Tools.",
        "hub_crash": "04. AI Crash Log Doctor  (Green/Blue Screen Fix)",
        "hub_crash_desc": "Automatically reads the latest Enigma2 crash log, pinpoints the crashing plugin, skin, or missing library in simple language, and provides a 1-Click Direct Repair button.",
        "hub_cleaner": "05. Deep Orphan Cleaner  (Surgical Flash Recovery)",
        "hub_cleaner_desc": "Surgical Flash cleanup: strips unused languages (keeps AR / EN / FR only), removes orphan picons missing from lamedb, purges old XtraEvent posters & deleted plugin configs.",
        "hub_care": "06. System Care & Uninstaller  (Doctor / Remove / RAM)",
        "hub_care_desc": "Plugin Health Scanner & Auto-Repair, Full Uninstall Manager, RAM & Cache Booster, and Instant Quick Filter.",
        "crash_kicker": "AI CRASH LOG DOCTOR  |  AUTO-DIAGNOSIS",
        "crash_title": "AI Crash Log Doctor — %d Crash Log(s) Analyzed",
        "crash_fix_btn": "Direct Fix",
        "crash_ai_btn": "Re-Scan Logs",
        "crash_hint": "OK / GREEN: Run Direct Fix  |  YELLOW: Re-Scan Crash Logs  |  RED: Back",
        "crash_none": "No Enigma2 crash logs found! Your receiver is running cleanly.",
        "cleaner_kicker": "DEEP ORPHAN CLEANER  |  SURGICAL FLASH RECOVERY",
        "cleaner_title": "Deep Orphan Cleaner — Reclaimable: %.2f MB (%d items)",
        "cleaner_run_btn": "Clean Selected",
        "cleaner_all_btn": "Clean ALL",
        "cleaner_hint": "OK / GREEN: Clean Selected  |  YELLOW: Full Surgical Sweep (ALL)  |  RED: Back",
        "care_title": "System Care & Maintenance Center",
        "care_ram": "RAM & Cache Booster (Free Memory Instantly)",
        "care_filter": "Quick Filter (Jump A-Z / IPTV / Skins / Sports / Quran)",
        "m_crash_doctor": "0. AI Crash Log Doctor (Green/Blue Screen Fix)",
        "m_deep_cleaner": "0B. Deep Orphan Cleaner (Surgical Flash Recovery)",
        "m_web_remote": "0C. QR Web Remote Control (Phone Port 8899 + IPTV/OSCam)",
        "m_lcd4linux": "0D. Lcd4linux Color Front LCD Controller",
        "m_rate_plugin": "0E. Rate Selected Plugin (Works / Broken on my Image)",
        "hub_web_lcd": "07. Phone QR Web Remote (8899) & Lcd4linux LCD",
        "hub_web_lcd_desc": "Scan QR on TV to open E2Store Web on your phone (Browse, Install, Crash Logs & Paste IPTV/OSCam directly) + Lcd4linux Front-Panel Color LCD Controller.",
        "care_web_remote": "QR Web Remote Server (Port 8899 — Scan from Phone)",
        "care_lcd4linux": "Lcd4linux Color Front-Panel LCD Presets & Installer",
        "compat_label": "Compatibility: %s",
        "batch_install": "Install Batch (%d)",
        "batch_remove": "Remove Batch (%d)",
        "hint_batch": "0/INFO: Select [v] (%d)  |  GREEN: Run Batch  |  MENU: Settings",
        "m_batch_toggle": "0A. Toggle Select Current Item [v]",
        "m_batch_all": "0B. Select ALL in Section",
        "m_batch_clear": "0C. Clear Batch Selection (%d)",
        "m_batch_run": "0D. Execute Batch (%d Selected)",
        "m_bg_task": "0F. View Running Background Task",
        "m_auto_picons": "0G. Auto-Picon Studio (By Receiver Satellites)",
        "post_install_gui_ask": "%s installed successfully!\n\nSome panels and plugins need an Enigma2 GUI reload to appear and run immediately.\n\nReload Enigma2 GUI now (takes ~10 seconds)?",
        "family_editions": "%d Versions",
        "family_kicker": "MULTI-VERSION FOLDER  |  PRESS OK TO BROWSE",
        "family_count_meta": "Grouped Versions: %d Editions",
        "family_open_hint": "Press OK to view and install any edition inside",
        "family_batch_msg": "Open this folder with OK first to select individual versions.",
        "family_list_title": "%s — All Editions (%d)",
    },
    "fr": {
        "store_categories": "Catégories du Store (%d Plugins)",
        "plugins_in_cat": "Plugins dans la catégorie (%d)",
        "exit": "Quitter",
        "back": "Retour",
        "open_cat": "Ouvrir",
        "install": "Installer",
        "remove": "Supprimer",
        "auto_update": "Maj Auto",
        "update_store": "Maj Store",
        "menu_btn": "MENU: Réglages",
        "cat_overview": "APERÇU DE LA CATÉGORIE",
        "plugin_details": "DÉTAILS DU PLUGIN  |  SOURCE OFFICIELLE",
        "uninstall_kicker": "GESTIONNAIRE DE DÉSINSTALLATION",
        "hint_main": "OK: Ouvrir / Installer  |  MENU: Supprimer / Langue / Couleur / Skin",
        "hint_uninstall": "OK / VERT: Supprimer l'élément  |  ROUGE: Retour",
        "cloud_synced": "Synchronisé Cloud",
        "direct_sources": "Sources Officielles Directes",
        "plugins_avail": "Plugins disponibles : %d",
        "source_mode": "Source : Mise à jour auto officielle",
        "compat": "Compatibilité : Toutes images OE2.0 & DreamOS",
        "dev_label": "Développeur : %s",
        "ver_size": "Version : v%s   |   Taille : %s",
        "fmt_label": "Format : %s",
        "status_line": "Édition : %s v%s\nMaj Auto : Active (%s)\nThème : %s | Langue : %s",
        "cat_all": "Tous les Plugins — Sources Officielles",
        "cat_panels": "Panels & Boutiques (AJPanel / Lululla / ElieSat / Ciefp...)",
        "cat_plugins_hub": "Collection Plugins (SkyBlue Display, HbbTV, Acherone, ESChColor, Quran mizouh...)",
        "cat_images": "Images Enigma2 (TeamBlue / SatDreamGR / Dream-Elite / EGAMI / OpenATV...)",
        "cat_multiboot": "MultiBoot (NeoBoot 9 Éditions / BarryAllen / EGAMI Boot / OpenMultiboot)",
        "cat_channels": "Listes de Chaînes (Ciefp / Morph883 / Vhannibal / MOHAMED_OS / Novaler)",
        "cat_bootlogos": "Bootlogos 4K (BootLogoSwapper / ElieSat / Sports / Nature / Ramadan)",
        "cat_backup": "Sauvegardes & Backups Prêts (SuperBackupImages / OpenATV / EGAMI / PurE2)",
        "cat_softcams": "Softcams, BISS & Clés (Ciefp OSCam Editor / BissFeedAutoKey / SoftCam Updater...)",
        "cat_iptv": "Lecteurs IPTV & Stalker (ES IPTV / HasBahCa / JediMakerXtream / XCplugin...)",
        "cat_sports_media": "Sports & Scores (FootOnsat / SkyBlue Football / Live Score / E2iPlayer)",
        "cat_epg_subtitles": "Sous-titres & Packs EPG (EPGImport, EPGTranslator, SubSupport Pro, Translate AI...)",
        "cat_skins": "Skins FullHD & 4K (Luka-FHD, Maxy Pro FHD, HD Glass 17, KravenHD, Fury-FHD...)",
        "cat_system_tools": "Outils Système (Mount Manager, E2 Doctor, WireGuard VPN...)",
        "cat_picons_feeds": "Picons & Feeds (E2Picons, ciefp, Ch Logo, Raed Black/White)",
        "cat_doctor": "Diagnostic & Réparation Auto des Plugins (Scan Complet)",
        "cat_doctor_desc": "Analyse complète de TOUS les plugins installés sur le récepteur : affiche Cassé, Arrêté (avec la cause exacte) ou Sain, et répare automatiquement fichiers manquants et dépendances.",
        "doctor_kicker": "DIAGNOSTIC PLUGINS  |  RÉPARATION AUTO",
        "doctor_title": "Analyse Plugins — Cassés: %d | Arrêtés: %d | Sains: %d",
        "doctor_repair": "Réparer",
        "doctor_repair_all": "Tout Réparer",
        "doctor_hint": "OK / VERT: Réparer la sélection  |  JAUNE: Tout réparer  |  ROUGE: Retour",
        "d_healthy": "SAIN",
        "d_stopped": "ARRÊTÉ",
        "d_broken": "CASSÉ",
        "d_empty": "Aucun plugin installé trouvé dans Enigma2.",
        "d_confirm_one": "Réparer automatiquement le plugin :\n\n%s\nÉtat : %s\nCause : %s\nAction : %s\n\nContinuer la réparation ?",
        "d_confirm_all": "%d plugin(s) avec problème(s) (%d Cassés, %d Arrêtés).\n\nLancer la réparation automatique pour TOUS ?",
        "d_all_ok": "Tous les %d plugins installés sont SAINS ! Aucune réparation nécessaire.",
        "cat_uninstall": "Désinstaller (Supprimer Plugins / Emus / Skins / Dossiers)",
        "cat_uninstall_desc": "Supprimez facilement tout plugin, softcam/emu (OSCam, NCam, CCcam...), skin, paquet ou dossier installé sur votre récepteur.",
        "uninstall_title": "Gestionnaire de Suppression — Choisir une catégorie",
        "uninstall_list_title": "Éléments installés sur le récepteur (%d)",
        "u_all": "Tout ce qui est installé (Plugins, Emus, Skins, Dossiers)",
        "u_plugins": "Plugins & Extensions installés",
        "u_softcams": "Softcams & Emus installés (OSCam / NCam / CCcam...)",
        "u_skins": "Skins installés (FHD / 4K)",
        "u_other": "Autres paquets installés (Feeds / Outils)",
        "u_manual": "Dossiers & Binaires manuels (/Extensions, /skins, /usr/bin)",
        "u_empty": "Aucun élément supprimable trouvé dans cette catégorie.",
        "u_confirm": "Voulez-vous supprimer définitivement :\n\n%s\nType : %s\nCible : %s\n\nCette action est irréversible.",
        "u_console_title": "Désinstallation mizou1984 — %s",
        "u_type_pkg": "Paquet système (%s)",
        "u_type_dir": "Dossier Plugin / Skin",
        "u_type_bin": "Binaire Softcam / Emu",
        "menu_title": "Paramètres & Outils Système mizou1984",
        "m_doctor": "1. Diagnostic & Réparation Auto des Plugins",
        "m_uninstall": "2. Désinstaller (Plugins / Emus / Skins)",
        "m_quick_filter": "3. Filtre Rapide (A-Z / Skins / IPTV / Coran)",
        "m_ram_boost": "4. Booster RAM & Cache (Libérer Mémoire)",
        "m_clean_junk": "5. Nettoyer Temp, Cache & Crash Logs (Libérer Flash)",
        "m_lang": "6. Langue du Panel  [%s]",
        "m_theme": "7. Couleur / Thème du Panel  [%s]",
        "m_layout": "8. Skin / Disposition du Panel  [%s]",
        "m_update": "9. Vérifier Mise à Jour du Store",
        "m_upgrade": "10. Mise à Jour Système (opkg / apt)",
        "m_restart_gui": "11. Redémarrer Interface Enigma2 (GUI)",
        "m_about": "12. À propos de mizou1984 Store",
        "choose_lang": "Choisir la langue du Panel",
        "choose_theme": "Choisir la couleur du Panel (Application immédiate)",
        "choose_layout": "Choisir le Skin du Panel (Application immédiate)",
        "choose_filter": "Filtre Rapide — Accès Direct",
        "filter_title": "Filtre : %s (%d)",
        "restart_confirm": "Redémarrer l'interface Enigma2 (GUI) maintenant ?",
        "up_to_date": "mizou1984 Store v%s est déjà à jour.",
        "unreachable": "Serveur de mise à jour inaccessible.\nVérifiez votre connexion Internet.",
        "upd_avail": "Nouvelle mise à jour mizou1984 Store v%s disponible !",
        "whats_new": "Nouveautés de la v%s :",
        "upd_ask": "Voulez-vous mettre à jour maintenant ?",
        "flash_free_lbl": "Flash : %.1f Mo",
        "flash_low_lbl": "FLASH FAIBLE : %.1f Mo !",
        "ram_free_lbl": "RAM : %.0f Mo",
        "flash_low_warn": "ATTENTION : Espace Flash interne faible !\n\nMémoire libre : %.1f Mo  (Minimum conseillé : %d Mo)\nCible : %s\n\nContinuer peut saturer la mémoire flash et bloquer le récepteur (Crash).\nVoulez-vous quand même installer ?",
        "ver_live_tag": "LIVE",
        "hub_home_title": "Hub Principal mizou1984 (%d Plugins vérifiés)",
        "hub_addons": "01. Plugins, Panels, Softcams & IPTV",
        "hub_addons_desc": "Panels, Bibliothèque Plugins, Softcams & Clés BISS, Lecteurs IPTV/Stalker, Sport & Live Score, Sous-titres & EPG.",
        "hub_visuals": "02. Skins 4K, Chaînes, Picons & Bootlogos",
        "hub_visuals_desc": "Skins FullHD & 4K, Listes de chaînes (Ciefp, Morph883, Vhannibal), Picons & Bootlogos 4K.",
        "hub_system": "03. Images, MultiBoot, Backup & Outils",
        "hub_system_desc": "Images Enigma2 officielles, MultiBoot (NeoBoot 9x, BarryAllen), Backups prêts & Outils système.",
        "hub_crash": "04. AI Crash Log Doctor  (Analyse Écran Vert/Bleu)",
        "hub_crash_desc": "Lit automatiquement le dernier Crash Log, identifie le plugin, skin ou module responsable en langage simple et propose une réparation en 1 clic.",
        "hub_cleaner": "05. Deep Orphan Cleaner  (Nettoyage Chirurgical Flash)",
        "hub_cleaner_desc": "Supprime les langues inutilisées (garde AR / EN / FR), picons orphelins absents de lamedb, vieux posters XtraEvent et configs résiduelles.",
        "hub_care": "06. Maintenance & Désinstallation  (Doctor / RAM)",
        "hub_care_desc": "Scanner de santé des plugins, Gestionnaire de désinstallation, Booster RAM & Filtre rapide.",
        "crash_kicker": "AI CRASH LOG DOCTOR  |  DIAGNOSTIC AUTO",
        "crash_title": "AI Crash Log Doctor — %d Crash Log(s) analysé(s)",
        "crash_fix_btn": "Réparer",
        "crash_ai_btn": "Re-scanner",
        "crash_hint": "OK / VERT: Réparation directe  |  JAUNE: Re-scanner  |  ROUGE: Retour",
        "crash_none": "Aucun fichier Crash Log trouvé ! Votre récepteur fonctionne proprement.",
        "cleaner_kicker": "DEEP ORPHAN CLEANER  |  NETTOYAGE CHIRURGICAL",
        "cleaner_title": "Deep Orphan Cleaner — Libérable : %.2f MB (%d éléments)",
        "cleaner_run_btn": "Nettoyer",
        "cleaner_all_btn": "Tout nettoyer",
        "cleaner_hint": "OK / VERT: Nettoyer la sélection  |  JAUNE: Nettoyage complet  |  ROUGE: Retour",
        "care_title": "Centre de Maintenance & Système",
        "care_ram": "RAM & Cache Booster (Libérer la mémoire)",
        "care_filter": "Filtre Rapide (A-Z / IPTV / Skins / Sport / Coran)",
        "m_crash_doctor": "0. AI Crash Log Doctor (Écran Vert/Bleu)",
        "m_deep_cleaner": "0B. Deep Orphan Cleaner (Nettoyage Flash)",
        "batch_install": "Installer Lot (%d)",
        "batch_remove": "Supprimer Lot (%d)",
        "hint_batch": "0/INFO: Sélection [v] (%d)  |  VERT: Exécuter Lot  |  MENU: Réglages",
        "m_batch_toggle": "0A. Cocher / Décocher l'élément [v]",
        "m_batch_all": "0B. Tout Sélectionner dans cette section",
        "m_batch_clear": "0C. Effacer la sélection (%d)",
        "m_batch_run": "0D. Exécuter le Lot (%d sélectionnés)",
        "m_bg_task": "0F. Voir la Tâche en Arrière-plan",
        "m_auto_picons": "0G. Studio Auto-Picon (Selon vos Satellites)",
        "post_install_gui_ask": "%s installé avec succès !\n\nCertains panels et plugins nécessitent un rechargement GUI pour fonctionner immédiatement.\n\nRecharger l'interface Enigma2 (GUI) maintenant (~10 sec) ?",
        "family_editions": "%d Versions",
        "family_kicker": "DOSSIER MULTI-VERSIONS  |  OK POUR OUVRIR",
        "family_count_meta": "Éditions groupées : %d Versions",
        "family_open_hint": "Appuyez sur OK pour afficher toutes les versions",
        "family_batch_msg": "Ouvrez ce dossier avec OK pour cocher les versions individuelles.",
        "family_list_title": "%s — Toutes les versions (%d)",
    },
    "tr": {
        "store_categories": "Mağaza Kategorileri (%d Eklenti)",
        "plugins_in_cat": "Kategorideki Eklentiler (%d)",
        "exit": "Çıkış",
        "back": "Geri",
        "open_cat": "Aç",
        "install": "Yükle",
        "remove": "Kaldır / Sil",
        "auto_update": "Oto Güncelle",
        "update_store": "Panel Güncelle",
        "menu_btn": "MENU: Ayarlar",
        "cat_overview": "KATEGORİ ÖZETİ",
        "plugin_details": "EKLENTİ DETAYLARI  |  RESMİ KAYNAK",
        "uninstall_kicker": "KALDIRMA YÖNETİCİSİ  |  CİHAZDAN SİL",
        "hint_main": "OK: Aç / Yükle  |  MENU: Sil / Dil / Renk / Skin",
        "hint_uninstall": "OK / YEŞİL: Seçileni Sil  |  KIRMIZI: Geri",
        "cloud_synced": "Bulut Senkronize",
        "direct_sources": "Doğrudan Resmi Kaynaklar",
        "plugins_avail": "Mevcut Eklenti: %d",
        "source_mode": "Kaynak: Otomatik Resmi Güncelleme",
        "compat": "Uyumluluk: Tüm OE2.0 & DreamOS İmajları",
        "dev_label": "Geliştirici: %s",
        "ver_size": "Sürüm: v%s   |   Boyut: %s",
        "fmt_label": "Format: %s",
        "status_line": "Sürüm: %s v%s\nOto-Güncelleme: Aktif (%s)\nTema: %s | Dil: %s",
        "cat_all": "Tüm Eklentiler — Resmi Kaynaklar",
        "cat_panels": "Paneller & Mağazalar (AJPanel / Lululla / ElieSat / Ciefp...)",
        "cat_plugins_hub": "Eklenti Koleksiyonu (SkyBlue Display, HbbTV, Acherone, ESChColor, Quran...)",
        "cat_images": "Enigma2 İmajları (TeamBlue / SatDreamGR / Dream-Elite / EGAMI / OpenATV...)",
        "cat_multiboot": "MultiBoot (NeoBoot 9 Sürüm / BarryAllen / EGAMI Boot / OpenMultiboot)",
        "cat_channels": "Kanal Listeleri (Ciefp / Morph883 / Vhannibal / MOHAMED_OS / Novaler)",
        "cat_bootlogos": "Bootlogos 4K (BootLogoSwapper / ElieSat / Spor / Doğa / Ramazan)",
        "cat_backup": "Yedekleme & Hazır Backuplar (SuperBackupImages / OpenATV / EGAMI / PurE2)",
        "cat_softcams": "Softcam, BISS & Key (Ciefp OSCam Editor / BissFeedAutoKey / SoftCam Updater)",
        "cat_iptv": "IPTV & Stalker (ES IPTV / HasBahCa / JediMakerXtream / XCplugin / XStreamity)",
        "cat_sports_media": "Spor & Canlı Skor (FootOnsat / SkyBlue Football / Live Score / E2iPlayer)",
        "cat_epg_subtitles": "Altyazı & EPG Paketleri (EPGImport, EPGTranslator, SubSupport Pro, Translate AI...)",
        "cat_skins": "FullHD & 4K Arayüzler (Luka-FHD, Maxy Pro FHD, HD Glass 17, KravenHD, Fury...)",
        "cat_system_tools": "Sistem Araçları (Mount Manager, E2 Doctor, WireGuard VPN...)",
        "cat_picons_feeds": "Piconlar & Feedler (E2Picons, ciefp, Ch Logo, Raed Black/White)",
        "cat_doctor": "Eklenti Sağlık Tarayıcı & Oto-Onarım (Tam Cihaz Taraması)",
        "cat_doctor_desc": "Cihazdaki TÜM eklentileri tarar: Bozuk, Durdurulmuş (kesin sebep ile) veya Sağlam durumunu gösterir ve eksik dosya/bağımlılıkları otomatik onarır.",
        "doctor_kicker": "EKLENTİ TARAYICI  |  OTOMATİK ONARIM",
        "doctor_title": "Cihaz Eklenti Taraması — Bozuk: %d | Sorunlu: %d | Sağlam: %d",
        "doctor_repair": "Seçileni Onar",
        "doctor_repair_all": "Tümünü Onar",
        "doctor_hint": "OK / YEŞİL: Seçileni Onar  |  SARI: Tümünü Onar  |  KIRMIZI: Geri",
        "d_healthy": "SAĞLAM",
        "d_stopped": "DURDURULDU",
        "d_broken": "BOZUK",
        "d_empty": "Enigma2 klasörlerinde kurulu eklenti bulunamadı.",
        "d_confirm_one": "Otomatik onarım başlatılsın mı?\n\n%s\nDurum: %s\nSebep: %s\nÇözüm: %s",
        "d_confirm_all": "%d sorunlu eklenti bulundu (%d Bozuk, %d Durdurulmuş).\n\nTÜM sorunları şimdi otomatik onar?",
        "d_all_ok": "Cihazdaki %d eklentinin tümü SAĞLAM! Onarım gerekmiyor.",
        "cat_uninstall": "Kaldırma Yöneticisi (Eklenti / Emu / Skin / Klasör Sil)",
        "cat_uninstall_desc": "Cihazınızda kurulu herhangi bir eklentiyi, softcam/emu (OSCam, NCam, CCcam...), skin veya klasörü güvenle silin.",
        "uninstall_title": "Kaldırma Yöneticisi — Silinecek Türü Seçin",
        "uninstall_list_title": "Cihazda Kurulu Öğeler (%d)",
        "u_all": "Kurulu Tüm Eklenti, Emu, Skin & Klasörler",
        "u_plugins": "Kurulu Eklentiler (Plugins)",
        "u_softcams": "Kurulu Softcam & Emular (OSCam / NCam / CCcam...)",
        "u_skins": "Kurulu Skinler (FHD / 4K)",
        "u_other": "Diğer Kurulu Paketler (Feed / Araçlar)",
        "u_manual": "Manuel Klasörler & Dosyalar (/Extensions, /skins, /usr/bin)",
        "u_empty": "Bu kategoride kaldırılacak öğe bulunamadı.",
        "u_confirm": "Kalıcı olarak silmek istediğinizden emin misiniz?\n\n%s\nTür: %s\nHedef: %s\n\nBu işlem geri alınamaz.",
        "u_console_title": "mizou1984 Kaldırıcı — Siliniyor: %s",
        "u_type_pkg": "Sistem Paketi (%s)",
        "u_type_dir": "Eklenti / Skin Klasörü",
        "u_type_bin": "Softcam / Emu Dosyası",
        "menu_title": "mizou1984 Panel Ayarları & Sistem Araçları",
        "m_doctor": "1. Eklenti Sağlık Tarayıcı & Oto-Onarım",
        "m_uninstall": "2. Kaldırma Yöneticisi (Eklenti / Emu / Skin Sil)",
        "m_quick_filter": "3. Hızlı Filtre (A-Z / Skin / IPTV / Kuran)",
        "m_ram_boost": "4. RAM & Önbellek Hızlandırıcı (Bellek Aç)",
        "m_clean_junk": "5. Geçici Dosya, Cache & Crash Log Temizle (Flash Aç)",
        "m_lang": "6. Panel Dili  [%s]",
        "m_theme": "7. Panel Renk Teması  [%s]",
        "m_layout": "8. Panel Skin Düzeni  [%s]",
        "m_update": "9. Mağaza Güncellemesini Kontrol Et",
        "m_upgrade": "10. Sistem Paket Güncellemesi (opkg / apt)",
        "m_restart_gui": "11. Enigma2 Arayüzünü Yeniden Başlat (GUI)",
        "m_about": "12. mizou1984 Store Hakkında",
        "choose_lang": "Panel Dilini Seçin",
        "choose_theme": "Panel Renk Temasını Seçin (Anında Uygulanır)",
        "choose_layout": "Panel Skin Düzenini Seçin (Anında Uygulanır)",
        "choose_filter": "Hızlı Filtre — Eklentilere Geç",
        "filter_title": "Filtrelendi: %s (%d)",
        "restart_confirm": "Enigma2 arayüzü (GUI) şimdi yeniden başlatılsın mı?",
        "up_to_date": "mizou1984 Store v%s güncel.",
        "unreachable": "Güncelleme sunucusuna ulaşılamadı.\nİnternet bağlantınızı kontrol edin.",
        "upd_avail": "Yeni mizou1984 Store v%s güncellemesi mevcut!",
        "whats_new": "v%s Yenilikleri:",
        "upd_ask": "Şimdi güncellemek istiyor musunuz?",
        "flash_free_lbl": "Flash: %.1f MB",
        "flash_low_lbl": "DÜŞÜK FLASH: %.1f MB!",
        "ram_free_lbl": "RAM: %.0f MB",
        "flash_low_warn": "UYARI: Dahili Flash Alanı Çok Az!\n\nBoş Alan: %.1f MB  (Önerilen en az: %d MB)\nHedef: %s\n\nKuruluma devam etmek flash belleği doldurabilir ve cihazı kilitleyebilir (Crash).\nYine de devam edilsin mi?",
        "ver_live_tag": "CANLI",
        "hub_home_title": "mizou1984 Ana Merkez (%d Doğrulanmış Eklenti)",
        "hub_addons": "01. Eklentiler, Paneller, Softcam & IPTV",
        "hub_addons_desc": "Paneller, Eklenti Arşivi, Softcam & BISS, IPTV/Stalker Oynatıcılar, Spor & Canlı Skor, Altyazı & EPG.",
        "hub_visuals": "02. Skinler 4K, Kanal Listeleri, Picon & Bootlogo",
        "hub_visuals_desc": "FullHD & 4K Skinler, Kanal Listeleri (Ciefp, Morph883, Vhannibal), Piconlar & 4K Bootlogolar.",
        "hub_system": "03. İmajlar, MultiBoot, Backup & Sistem Araçları",
        "hub_system_desc": "Resmi Enigma2 İmajları, MultiBoot (NeoBoot, BarryAllen), Hazır Backuplar & Sistem Araçları.",
        "hub_crash": "04. AI Crash Log Doctor  (Yeşil/Mavi Ekran Analizi)",
        "hub_crash_desc": "Son Crash Log dosyasını otomatik okur, çökmeye neden olan eklenti/skin/kütüphaneyi tespit eder ve tek tıkla onarım sunar.",
        "hub_cleaner": "05. Deep Orphan Cleaner  (Derin Flash Temizleyici)",
        "hub_cleaner_desc": "Kullanılmayan dilleri (sadece AR/EN/FR kalır), lamedb dışı yetim piconları, eski XtraEvent posterlerini ve kalan ayarları temizler.",
        "hub_care": "06. Sistem Bakımı & Kaldırma  (Doktor / RAM)",
        "hub_care_desc": "Eklenti Sağlık Tarayıcı, Kaldırma Yöneticisi, RAM Booster ve Hızlı Filtre.",
        "crash_kicker": "AI CRASH LOG DOCTOR  |  OTOMATİK TEŞHİS",
        "crash_title": "AI Crash Log Doctor — %d Hata Kaydı Analiz Edildi",
        "crash_fix_btn": "Onar",
        "crash_ai_btn": "Yeniden Tara",
        "crash_hint": "OK / YEŞİL: Doğrudan Onar  |  SARI: Yeniden Tara  |  KIRMIZI: Geri",
        "crash_none": "Hata kaydı (Crash Log) bulunamadı! Cihazınız sorunsuz çalışıyor.",
        "cleaner_kicker": "DEEP ORPHAN CLEANER  |  DERİN FLASH TEMİZLİK",
        "cleaner_title": "Deep Orphan Cleaner — Kazanılacak Alan: %.2f MB (%d öğe)",
        "cleaner_run_btn": "Temizle",
        "cleaner_all_btn": "Tümünü Temizle",
        "cleaner_hint": "OK / YEŞİL: Seçileni Temizle  |  SARI: Tam Temizlik  |  KIRMIZI: Geri",
        "care_title": "Sistem Bakım ve Yönetim Merkezi",
        "care_ram": "RAM & Önbellek Hızlandırıcı",
        "care_filter": "Hızlı Filtre (A-Z / IPTV / Skin / Spor / Kuran)",
        "m_crash_doctor": "0. AI Crash Log Doctor (Yeşil/Mavi Ekran Onarım)",
        "m_deep_cleaner": "0B. Deep Orphan Cleaner (Derin Flash Temizleyici)",
        "batch_install": "Toplu Yükle (%d)",
        "batch_remove": "Toplu Sil (%d)",
        "hint_batch": "0/INFO: Çoklu Seçim [v] (%d)  |  YEŞİL: Toplu İşlem  |  MENU: Ayarlar",
        "m_batch_toggle": "0A. Geçerli Öğeyi Seç / Kaldır [v]",
        "m_batch_all": "0B. Bölümdeki Tümünü Seç",
        "m_batch_clear": "0C. Seçimi Temizle (%d)",
        "m_batch_run": "0D. Toplu İşlemi Başlat (%d Seçili)",
        "m_bg_task": "0F. Arka Plandaki Görevi Gör",
        "m_auto_picons": "0G. Otomatik Picon Stüdyosu (Uyduya Göre)",
        "post_install_gui_ask": "%s başarıyla yüklendi!\n\nBazı paneller ve eklentilerin hemen görünmesi ve çalışması için Enigma2 arayüzünün (GUI) yeniden yüklenmesi gerekir.\n\nEnigma2 GUI şimdi yeniden başlatılsın mı?",
        "family_editions": "%d Sürüm",
        "family_kicker": "ÇOKLU SÜRÜM KLASÖRÜ  |  AÇMAK İÇİN OK",
        "family_count_meta": "Toplanan Sürümler: %d Adet",
        "family_open_hint": "İçindeki tüm sürümleri görmek için OK tuşuna basın",
        "family_batch_msg": "Tek tek sürüm seçmek için önce bu klasörü OK ile açın.",
        "family_list_title": "%s — Tüm Sürümler (%d)",
    },
    "ar": {
        "store_categories": "أقسام المتجر (%d إضافة)",
        "plugins_in_cat": "إضافات القسم (%d)",
        "exit": "خروج",
        "back": "رجوع",
        "open_cat": "فتح",
        "install": "تثبيت",
        "remove": "حذف من الجهاز",
        "auto_update": "تحديث تلقائي",
        "update_store": "تحديث المتجر",
        "menu_btn": "MENU: إعدادات",
        "cat_overview": "نظرة عامة على القسم",
        "plugin_details": "تفاصيل الإضافة  |  مصدر رسمي",
        "uninstall_kicker": "مدير الحذف الشامل من الريسيفر",
        "hint_main": "OK: فتح / تثبيت  |  MENU: حذف / لغة / لون / سكين",
        "hint_uninstall": "OK / أخضر: حذف العنصر المحدد  |  أحمر: رجوع",
        "cloud_synced": "مزامنة سحابية نشطة",
        "direct_sources": "مصادر المطورين الرسمية",
        "plugins_avail": "عدد الإضافات المتوفرة: %d",
        "source_mode": "المصدر: تحديث تلقائي مباشر من المطور",
        "compat": "التوافق: جميع صور OE2.0 و DreamOS",
        "dev_label": "المطور: %s",
        "ver_size": "الإصدار: v%s   |   الحجم: %s",
        "fmt_label": "الصيغة: %s",
        "status_line": "الإصدار: %s v%s\nالتحديث التلقائي: مفعل (%s)\nاللون: %s | اللغة: %s",
        "cat_all": "جميع الإضافات — المصادر الرسمية",
        "cat_panels": "البانلز ومتاجر الإضافات (AJPanel / Lululla / ElieSat / Ciefp...)",
        "cat_plugins_hub": "البلوجن (SkyBlue Display, HbbTV, Acherone, ESChColor, قارئ القرآن mizouh...)",
        "cat_images": "صور إنيجما2 (TeamBlue / SatDreamGR / Dream-Elite / EGAMI / OpenATV / OpenPLi...)",
        "cat_multiboot": "MultiBoot (9 نسخ NeoBoot / BarryAllen / EGAMI Boot / OpenMultiboot)",
        "cat_channels": "قوائم القنوات Channel (Ciefp / Morph883 / Vhannibal / MOHAMED_OS)",
        "cat_bootlogos": "البوت لوقو Bootlogos 4K (BootLogoSwapper / ElieSat / Sports / Nature)",
        "cat_backup": "الباك اب وباكابات جاهزة ومجربة (SuperBackupImages / OpenATV / EGAMI / PurE2)",
        "cat_softcams": "الإيموهات والشفرات (Ciefp OSCam Editor / E2BissKey / BissFeedAutoKey / SoftCam)",
        "cat_iptv": "مشغلات IPTV و Stalker (ES IPTV / HasBahCa / JediMakerXtream / XCplugin...)",
        "cat_sports_media": "الرياضة والنتائج الحية (FootOnsat / SkyBlue Football / Live Score / E2iPlayer)",
        "cat_epg_subtitles": "الترجمة ودليل البرامج EPG (EPGImport, EPGTranslator, SubSupport Pro, Translate AI...)",
        "cat_skins": "السكينز FullHD و 4K (Luka-FHD, Maxy Pro FHD, HD Glass 17, KravenHD, Fury...)",
        "cat_system_tools": "أدوات النظام (Mount Manager, E2 Doctor, Dish Pointer, WireGuard VPN...)",
        "cat_picons_feeds": "البيكونز (E2Picons, ciefp, Ch Logo, Raed Black/White)",
        "cat_doctor": "فحص وتصحيح جميع بلوجنات الجهاز (مسح شامل وإصلاح تلقائي)",
        "cat_doctor_desc": "يمسح كامل الجهاز ويتفقد كل البلوجنات المثبتة مع ذكر حالتها: عاطل، متوقف لسبب (مع ذكر السبب بدقة)، أو سليم؛ ويقوم بتصحيح أي بلوجن تالف أو ناقص ملف أو مكتبة بايثون تلقائياً.",
        "doctor_kicker": "فحص صحة البلوجنات  |  تصحيح تلقائي شامل",
        "doctor_title": "نتائج فحص الجهاز — عاطل: %d | متوقف: %d | سليم: %d",
        "doctor_repair": "تصحيح المحدد",
        "doctor_repair_all": "تصحيح الكل",
        "doctor_hint": "OK / أخضر: تصحيح البلوجن المحدد  |  أصفر: تصحيح جميع الأعطال  |  أحمر: رجوع",
        "d_healthy": "سليم",
        "d_stopped": "متوقف لسبب",
        "d_broken": "عاطل",
        "d_empty": "لم يتم العثور على بلوجنات مثبتة في مسارات إنيجما2.",
        "d_confirm_one": "هل تريد تشغيل التصحيح التلقائي للبلوجن:\n\n%s\nالحالة: %s\nالسبب: %s\nالتصحيح المقترح: %s",
        "d_confirm_all": "تم اكتشاف %d بلوجن بها مشاكل (%d عاطل، %d متوقف لسبب).\n\nهل تريد تصحيح جميع الأعطال والملفات الناقصة تلقائياً الآن؟",
        "d_all_ok": "جميع البلوجنات المثبتة (%d) سليمة 100%% ولا توجد أي أعطال!",
        "cat_uninstall": "مدير الحذف الشامل (حذف أي بلوجن / إيمو / سكين / مجلد)",
        "cat_uninstall_desc": "احذف بأمان أي بلوجن أو إيمو (OSCam, NCam, CCcam...) أو سكين أو حزمة أو مجلد مثبت على الريسيفر.",
        "uninstall_title": "مدير الحذف الشامل — اختر نوع الملفات للحذف",
        "uninstall_list_title": "العناصر المثبتة على الجهاز (%d)",
        "u_all": "جميع العناصر المثبتة (بلوجنز / إيموهات / سكينز / مجلدات)",
        "u_plugins": "البلوجنز والإضافات المثبتة",
        "u_softcams": "الإيموهات المثبتة (OSCam / NCam / CCcam / GCam...)",
        "u_skins": "السكينز المثبتة (FHD / 4K)",
        "u_other": "حزم وأدوات أخرى مثبتة",
        "u_manual": "المجلدات والملفات اليدوية (/Extensions, /skins, /usr/bin)",
        "u_empty": "لا توجد عناصر قابلة للحذف في هذا القسم.",
        "u_confirm": "هل أنت متأكد من الحذف النهائي من الجهاز؟\n\n%s\nالنوع: %s\nالمسار: %s\n\nلا يمكن التراجع بعد الحذف.",
        "u_console_title": "مدير حذف mizou1984 — جارٍ حذف %s",
        "u_type_pkg": "حزمة نظام (%s)",
        "u_type_dir": "مجلد بلوجن / سكين",
        "u_type_bin": "ملف إيمو / سوفتكام",
        "menu_title": "إعدادات وأدوات النظام — بانل mizou1984",
        "m_doctor": "1. فحص وتصحيح بلوجنات الجهاز (مسح شامل)",
        "m_uninstall": "2. مدير الحذف الشامل (حذف بلوجن / إيمو / سكين)",
        "m_quick_filter": "3. تصفية سريعة (A-Z / السكينز / IPTV / القرآن)",
        "m_ram_boost": "4. تسريع وتفريغ الرام والكاش (RAM Booster)",
        "m_clean_junk": "5. تنظيف الملفات المؤقتة والكراش (توسيع الفلاش)",
        "m_lang": "6. لغة البانل  [%s]",
        "m_theme": "7. لون البانل  [%s]",
        "m_layout": "8. سكين وتخطيط البانل  [%s]",
        "m_update": "9. فحص تحديث المتجر",
        "m_upgrade": "10. تحديث حزم النظام (opkg / apt)",
        "m_restart_gui": "11. إعادة تشغيل واجهة إنيجما2 (Restart GUI)",
        "m_about": "12. حول متجر mizou1984",
        "choose_lang": "اختر لغة البانل",
        "choose_theme": "اختر لون البانل (تطبيق فوري)",
        "choose_layout": "اختر سكين البانل (تطبيق فوري)",
        "choose_filter": "تصفية سريعة — انتقال مباشر للإضافات",
        "filter_title": "تصفية: %s (%d)",
        "restart_confirm": "هل تريد إعادة تشغيل واجهة إنيجما2 (Restart GUI) الآن؟",
        "up_to_date": "متجر mizou1984 إصدار v%s محدث لآخر نسخة.",
        "unreachable": "تعذر الاتصال بخادم التحديث.\nتحقق من اتصال الإنترنت.",
        "upd_avail": "يتوفر تحديث جديد لمتجر mizou1984 إصدار v%s!",
        "whats_new": "ما الجديد في الإصدار v%s:",
        "upd_ask": "هل تريد التحديث الآن؟",
        "flash_free_lbl": "فلاش: %.1f MB",
        "flash_low_lbl": "تحذير فلاش: %.1f MB!",
        "ram_free_lbl": "رام: %.0f MB",
        "flash_low_warn": "تحذير: المساحة الداخلية للريسيفر منخفضة جداً!\n\nالمساحة الفارغة المتبقية: %.1f MB  (الحد الآمن: %d MB)\nالإضافة: %s\n\nالاستمرار في التثبيت قد يؤدي لامتلاء الفلاشة أو تجمد الجهاز (Crash).\nهل تريد المتابعة رغم التحذير؟",
        "ver_live_tag": "مباشر",
        "hub_home_title": "المركز الرئيسي لبانل mizou1984 (%d إضافة معتمدة)",
        "hub_addons": "01. مركز البلوجنز والبانلات والإيموهات والـ IPTV",
        "hub_addons_desc": "البانلات، مكتبة البلوجنز، السوفتكام وشفرات BISS، مشغلات IPTV والستالكر، الرياضة والنتائج، الترجمة والـ EPG.",
        "hub_visuals": "02. استوديو السكينات والقنوات والبيكونات والبوت لوقو",
        "hub_visuals_desc": "سكينات FHD/4K (لوكا، ماكسي، HD Glass 17، كرافن، فوري)، قوائم القنوات، البيكونات وبوت لوقو 4K.",
        "hub_system": "03. الصور الرسمية والمالتيبوت والباك أب وأدوات النظام",
        "hub_system_desc": "تحميل الصور الرسمية مباشرة، مالتيبوت (NeoBoot 9 نسخ، BarryAllen)، باكابات جاهزة مجربة وأدوات النظام.",
        "hub_crash": "04. محلل الشاشة الخضراء والزرقاء الذكي (AI Crash Doctor)",
        "hub_crash_desc": "يقرأ آخر ملف Crash Log تلقائياً، يحدد الإضافة أو السكين أو المكتبة المسببة للعطل بلغة بسيطة، ويعرض زر إصلاح مباشر بضغطة زر.",
        "hub_cleaner": "05. المنظّف الجراحي العميق للفلاش (Deep Orphan Cleaner)",
        "hub_cleaner_desc": "تنظيف عميق للفلاش: حذف اللغات غير المستخدمة (الإبقاء على AR/EN/FR فقط)، البيكونات اليتيمة خارج lamedb، بوسترات XtraEvent القديمة ومخلفات الإضافات المحذوفة.",
        "hub_web_lcd": "07. لوحة الهاتف QR (منفذ 8899) وشاشة Lcd4linux",
        "hub_web_lcd_desc": "امسح رمز QR بهاتفك لفتح E2Store Web فوراً (تثبيت الإضافات، تقارير الأعطال، ولصق اشتراكات IPTV وأسطر OSCam) + التحكم بشاشة الرسيفر الأمامية الملونة Lcd4linux.",
        "care_web_remote": "لوحة تحكم الويب مع رمز QR (منفذ 8899 — تحكم من الهاتف)",
        "care_lcd4linux": "التحكم بشاشة الرسيفر الأمامية الملونة (Lcd4linux)",
        "m_web_remote": "0C. لوحة الهاتف QR (منفذ 8899 + لصق IPTV و OSCam)",
        "m_lcd4linux": "0D. شاشة الرسيفر الأمامية الملونة (Lcd4linux)",
        "m_rate_plugin": "0E. تقييم الإضافة (تعمل / لا تعمل على صورتي)",
        "compat_label": "التوافق الحي: %s",
        "hub_care": "06. مركز الصيانة ومدير الحذف وتحسين الأداء",
        "hub_care_desc": "فحص وإصلاح البلوجنز المثبتة، مدير الحذف الشامل، تسريع الرام، والفلتر السريع.",
        "crash_kicker": "محلل الأعطال الذكي  |  AI CRASH LOG DOCTOR",
        "crash_title": "محلل الشاشة الخضراء والزرقاء — تم تحليل %d ملف عطل",
        "crash_fix_btn": "إصلاح مباشر",
        "crash_ai_btn": "إعادة الفحص",
        "crash_hint": "OK / أخضر: تنفيذ الإصلاح المباشر  |  أصفر: إعادة فحص السجلات  |  أحمر: رجوع",
        "crash_none": "ممتاز! لا توجد ملفات أعطال (Crash Logs) حالياً على الريسيفر.",
        "cleaner_kicker": "المنظّف الجراحي العميق للفلاش  |  DEEP ORPHAN CLEANER",
        "cleaner_title": "المنظّف الجراحي — مساحة قابلة للاستعادة: %.2f MB (%d عنصر)",
        "cleaner_run_btn": "تنظيف المحدد",
        "cleaner_all_btn": "تنظيف الكل",
        "cleaner_hint": "OK / أخضر: تنظيف القسم المحدد  |  أصفر: تنظيف جراحي شامل للكل  |  أحمر: رجوع",
        "care_title": "مركز الصيانة الشاملة وإدارة الجهاز",
        "care_ram": "تسريع الرام وتنظيف الكاش فوراً (RAM Booster)",
        "care_filter": "فلتر سريع (أبجدي A-Z / سكينات / IPTV / رياضة / قرآن)",
        "m_crash_doctor": "0. محلل الشاشة الخضراء والزرقاء الذكي (AI Crash Doctor)",
        "m_deep_cleaner": "0B. المنظّف الجراحي العميق للفلاش (Deep Cleaner)",
        "batch_install": "تثبيت جماعي (%d)",
        "batch_remove": "حذف جماعي (%d)",
        "hint_batch": "0/INFO: تحديد [v] (%d)  |  أخضر: تنفيذ جماعي  |  MENU: إعدادات",
        "m_batch_toggle": "0A. تحديد / إلغاء تحديد العنصر الحالي [v]",
        "m_batch_all": "0B. تحديد الكل في هذا القسم",
        "m_batch_clear": "0C. مسح التحديد الجماعي (%d)",
        "m_batch_run": "0D. تنفيذ العملية الجماعية (%d عناصر)",
        "m_bg_task": "0F. عرض المهمة الجارية بالخلفية",
        "m_auto_picons": "0G. استوديو البيكونز التلقائي (حسب أقمار جهازك)",
        "post_install_gui_ask": "تم تثبيت %s بنجاح!\n\nبعض البانلات والبلوجنز تحتاج لإعادة تنشيط واجهة إنيجما2 (Restart GUI) لتظهر وتعمل مباشرة.\n\nهل تريد إعادة تشغيل الواجهة الآن (حوالي 10 ثوانٍ)؟",
        "family_editions": "%d نسخ",
        "family_kicker": "مجلد نسخ متعددة  |  اضغط OK لعرض النسخ",
        "family_count_meta": "عدد النسخ المجمعة: %d نسخة",
        "family_open_hint": "اضغط OK لفتح واختيار النسخة المطلوبة",
        "family_batch_msg": "افتح هذا المجلد بالضغط على OK أولاً لتحديد النسخ بداخله.",
        "family_list_title": "%s — جميع النسخ (%d)",
    },
    "es": {
        "store_categories": "Categorías de la Tienda (%d Plugins)",
        "plugins_in_cat": "Plugins en la Categoría (%d)",
        "exit": "Salir",
        "back": "Volver",
        "open_cat": "Abrir",
        "install": "Instalar",
        "remove": "Eliminar",
        "auto_update": "Auto-Act.",
        "update_store": "Act. Tienda",
        "menu_btn": "MENU: Ajustes",
        "cat_overview": "RESUMEN DE CATEGORÍA",
        "plugin_details": "DETALLES DEL PLUGIN  |  FUENTE OFICIAL",
        "uninstall_kicker": "GESTOR DE DESINSTALACIÓN",
        "hint_main": "OK: Abrir / Instalar  |  MENU: Eliminar / Idioma / Color / Skin",
        "hint_uninstall": "OK / VERDE: Eliminar selección  |  ROJO: Volver",
        "cloud_synced": "Sincronizado en la Nube",
        "direct_sources": "Fuentes Oficiales Directas",
        "plugins_avail": "Plugins disponibles: %d",
        "source_mode": "Modo: Actualización automática oficial",
        "compat": "Compatibilidad: Todas las imágenes OE2.0 y DreamOS",
        "dev_label": "Desarrollador: %s",
        "ver_size": "Versión: v%s   |   Tamaño: %s",
        "fmt_label": "Formato: %s",
        "status_line": "Edición: %s v%s\nAuto-Act: Activa (%s)\nTema: %s | Idioma: %s",
        "cat_all": "Todos los Plugins — Fuentes Oficiales",
        "cat_panels": "Paneles y Tiendas (AJPanel / Lululla / ElieSat / Ciefp...)",
        "cat_plugins_hub": "Colección Plugins (SkyBlue Display, HbbTV, Acherone, ESChColor, Quran...)",
        "cat_images": "Imágenes Enigma2 (TeamBlue / SatDreamGR / Dream-Elite / EGAMI / OpenATV...)",
        "cat_multiboot": "MultiBoot (NeoBoot 9 Ediciones / BarryAllen / EGAMI Boot / OpenMultiboot)",
        "cat_channels": "Listas de Canales (Ciefp / Morph883 / Vhannibal / MOHAMED_OS / Novaler)",
        "cat_bootlogos": "Bootlogos 4K (BootLogoSwapper / ElieSat / Deportes / Naturaleza)",
        "cat_backup": "Backups y Backups Listos (SuperBackupImages / OpenATV / EGAMI / PurE2)",
        "cat_softcams": "Softcams, BISS y Claves (Ciefp OSCam Editor / BissFeedAutoKey / SoftCam)",
        "cat_iptv": "Reproductores IPTV (ES IPTV / HasBahCa / JediMakerXtream / XCplugin...)",
        "cat_sports_media": "Deportes y Marcador (FootOnsat / SkyBlue Football / Live Score / E2iPlayer)",
        "cat_epg_subtitles": "Subtítulos y Paquetes EPG (EPGImport, EPGTranslator, SubSupport Pro, Translate AI...)",
        "cat_skins": "Skins FullHD y 4K (Luka-FHD, Maxy Pro FHD, HD Glass 17, KravenHD, Fury...)",
        "cat_system_tools": "Herramientas del Sistema (Mount Manager, E2 Doctor, WireGuard VPN...)",
        "cat_picons_feeds": "Picons y Feeds (E2Picons, ciefp, Ch Logo, Raed Black/White)",
        "cat_doctor": "Escáner de Salud y Auto-Reparación de Plugins",
        "cat_doctor_desc": "Escanea TODOS los plugins instalados en el receptor: muestra Roto, Detenido (con motivo exacto) o Sano, y repara automáticamente archivos faltantes o dependencias.",
        "doctor_kicker": "ESCÁNER DE PLUGINS  |  AUTO-REPARACIÓN",
        "doctor_title": "Escaneo de Plugins — Rotos: %d | Detenidos: %d | Sanos: %d",
        "doctor_repair": "Reparar",
        "doctor_repair_all": "Reparar TODO",
        "doctor_hint": "OK / VERDE: Reparar selección  |  AMARILLO: Reparar TODO  |  ROJO: Volver",
        "d_healthy": "SANO",
        "d_stopped": "DETENIDO",
        "d_broken": "ROTO",
        "d_empty": "No se encontraron plugins instalados en Enigma2.",
        "d_confirm_one": "¿Ejecutar auto-reparación para el plugin?\n\n%s\nEstado: %s\nCausa: %s\nSolución: %s",
        "d_confirm_all": "Se encontraron %d plugin(s) con problemas (%d Rotos, %d Detenidos).\n\n¿Reparar TODOS automáticamente ahora?",
        "d_all_ok": "¡Todos los %d plugins instalados están SANOS! No requiere reparación.",
        "cat_uninstall": "Desinstalador (Eliminar Plugins / Emus / Skins / Carpetas)",
        "cat_uninstall_desc": "Elimina de forma segura cualquier plugin, softcam/emu, skin, paquete o carpeta instalada en tu receptor.",
        "uninstall_title": "Gestor de Desinstalación — Selecciona categoría",
        "uninstall_list_title": "Elementos instalados en el receptor (%d)",
        "u_all": "Todo lo instalado (Plugins, Emus, Skins, Carpetas)",
        "u_plugins": "Plugins y Extensiones instalados",
        "u_softcams": "Softcams y Emus instalados (OSCam / NCam / CCcam...)",
        "u_skins": "Skins instalados (FHD / 4K)",
        "u_other": "Otros paquetes instalados (Feeds / Herramientas)",
        "u_manual": "Carpetas y Binarios manuales (/Extensions, /skins, /usr/bin)",
        "u_empty": "No se encontraron elementos eliminables.",
        "u_confirm": "¿Seguro que deseas eliminar permanentemente?\n\n%s\nTipo: %s\nDestino: %s\n\nNo se puede deshacer.",
        "u_console_title": "Desinstalador mizou1984 — Eliminando %s",
        "u_type_pkg": "Paquete del sistema (%s)",
        "u_type_dir": "Carpeta de Plugin / Skin",
        "u_type_bin": "Binario Softcam / Emu",
        "menu_title": "Ajustes y Herramientas del Sistema mizou1984",
        "m_doctor": "1. Escáner de Salud y Auto-Reparación de Plugins",
        "m_uninstall": "2. Gestor de Desinstalación (Plugins / Emus / Skins)",
        "m_quick_filter": "3. Filtro Rápido (A-Z / Skins / IPTV / Corán)",
        "m_ram_boost": "4. Optimizar RAM y Caché (Liberar Memoria)",
        "m_clean_junk": "5. Limpiar Temporales y Crash Logs (Liberar Flash)",
        "m_lang": "6. Idioma del Panel  [%s]",
        "m_theme": "7. Color / Tema del Panel  [%s]",
        "m_layout": "8. Skin / Diseño del Panel  [%s]",
        "m_update": "9. Buscar Actualización de la Tienda",
        "m_upgrade": "10. Actualizar Paquetes del Sistema (opkg / apt)",
        "m_restart_gui": "11. Reiniciar Interfaz Enigma2 (GUI)",
        "m_about": "12. Acerca de mizou1984 Store",
        "choose_lang": "Seleccionar idioma del Panel",
        "choose_theme": "Seleccionar color del Panel (Cambio instantáneo)",
        "choose_layout": "Seleccionar Skin del Panel (Cambio instantáneo)",
        "choose_filter": "Filtro Rápido — Saltar a Plugins",
        "filter_title": "Filtro: %s (%d)",
        "restart_confirm": "¿Reiniciar la interfaz de Enigma2 (GUI) ahora?",
        "up_to_date": "mizou1984 Store v%s está actualizado.",
        "unreachable": "No se pudo conectar al servidor de actualización.\nComprueba tu conexión.",
        "upd_avail": "¡Nueva actualización de mizou1984 Store v%s disponible!",
        "whats_new": "Novedades en v%s:",
        "upd_ask": "¿Quieres actualizar ahora?",
        "flash_free_lbl": "Flash: %.1f MB",
        "flash_low_lbl": "FLASH BAJA: %.1f MB!",
        "ram_free_lbl": "RAM: %.0f MB",
        "flash_low_warn": "¡ADVERTENCIA: Poco espacio en la memoria Flash interna!\n\nEspacio libre: %.1f MB  (Mínimo recomendado: %d MB)\nElemento: %s\n\nInstalar ahora puede llenar la flash y congelar el receptor (Crash).\n¿Deseas continuar de todos modos?",
        "ver_live_tag": "EN VIVO",
        "hub_home_title": "Centro Ejecutivo mizou1984 (%d Plugins verificados)",
        "hub_addons": "01. Plugins, Paneles, Softcams e IPTV",
        "hub_addons_desc": "Paneles, Biblioteca de Plugins, Softcams y BISS, Reproductores IPTV/Stalker, Deportes y Subtítulos/EPG.",
        "hub_visuals": "02. Skins 4K, Listas de Canales, Picons y Bootlogos",
        "hub_visuals_desc": "Skins FullHD y 4K, Listas de canales (Ciefp, Morph883, Vhannibal), Picons y Bootlogos 4K.",
        "hub_system": "03. Imágenes, MultiBoot, Backups y Herramientas",
        "hub_system_desc": "Imágenes Enigma2 oficiales, MultiBoot (NeoBoot, BarryAllen), Backups probados y herramientas del sistema.",
        "hub_crash": "04. AI Crash Log Doctor  (Reparación Pantalla Verde/Azul)",
        "hub_crash_desc": "Lee el último Crash Log automáticamente, identifica el plugin, skin o librería culpable en lenguaje sencillo y ofrece reparación directa.",
        "hub_cleaner": "05. Deep Orphan Cleaner  (Limpieza Quirúrgica Flash)",
        "hub_cleaner_desc": "Elimina idiomas no usados (mantiene AR/EN/FR), picons huérfanos fuera de lamedb, pósters viejos de XtraEvent y restos de plugins borrados.",
        "hub_care": "06. Mantenimiento y Desinstalador  (Doctor / RAM)",
        "hub_care_desc": "Escáner de salud de plugins, Desinstalador completo, Liberador de RAM y Filtro rápido.",
        "crash_kicker": "AI CRASH LOG DOCTOR  |  DIAGNÓSTICO AUTOMÁTICO",
        "crash_title": "AI Crash Log Doctor — %d Registro(s) analizado(s)",
        "crash_fix_btn": "Reparar",
        "crash_ai_btn": "Re-escanear",
        "crash_hint": "OK / VERDE: Reparación directa  |  AMARILLO: Re-escanear  |  ROJO: Volver",
        "crash_none": "No se encontraron registros de fallo (Crash Logs). Tu receptor está sano.",
        "cleaner_kicker": "DEEP ORPHAN CLEANER  |  LIMPIEZA QUIRÚRGICA",
        "cleaner_title": "Deep Orphan Cleaner — Recuperable: %.2f MB (%d elementos)",
        "cleaner_run_btn": "Limpiar",
        "cleaner_all_btn": "Limpiar TODO",
        "cleaner_hint": "OK / VERDE: Limpiar selección  |  AMARILLO: Limpieza total  |  ROJO: Volver",
        "care_title": "Centro de Mantenimiento del Sistema",
        "care_ram": "Liberar RAM y Caché al instante",
        "care_filter": "Filtro Rápido (A-Z / IPTV / Skins / Deportes)",
        "m_crash_doctor": "0. AI Crash Log Doctor (Pantalla Verde/Azul)",
        "m_deep_cleaner": "0B. Deep Orphan Cleaner (Limpieza Flash)",
        "batch_install": "Instalar Lote (%d)",
        "batch_remove": "Eliminar Lote (%d)",
        "hint_batch": "0/INFO: Selección [v] (%d)  |  VERDE: Ejecutar Lote  |  MENU: Ajustes",
        "m_batch_toggle": "0A. Marcar / Desmarcar Elemento [v]",
        "m_batch_all": "0B. Seleccionar TODO en la Sección",
        "m_batch_clear": "0C. Limpiar Selección (%d)",
        "m_batch_run": "0D. Ejecutar Lote (%d marcados)",
        "m_bg_task": "0F. Ver Tarea en Segundo Plano",
        "m_auto_picons": "0G. Estudio Auto-Picon (Según tus Satélites)",
        "post_install_gui_ask": "¡%s instalado con éxito!\n\nAlgunos paneles y plugins necesitan recargar la interfaz GUI para funcionar de inmediato.\n\n¿Recargar Enigma2 GUI ahora (~10 seg)?",
        "family_editions": "%d Versiones",
        "family_kicker": "CARPETA MULTI-VERSIÓN  |  PULSA OK",
        "family_count_meta": "Versiones agrupadas: %d",
        "family_open_hint": "Pulsa OK para ver e instalar cualquier versión",
        "family_batch_msg": "Abre primero esta carpeta con OK para seleccionar versiones.",
        "family_list_title": "%s — Todas las Versiones (%d)",
    },
    "de": {
        "store_categories": "Store-Kategorien (%d Plugins)",
        "plugins_in_cat": "Plugins in Kategorie (%d)",
        "exit": "Beenden",
        "back": "Zurück",
        "open_cat": "Öffnen",
        "install": "Installieren",
        "remove": "Entfernen",
        "auto_update": "Auto-Update",
        "update_store": "Store Update",
        "menu_btn": "MENU: Optionen",
        "cat_overview": "KATEGORIE-ÜBERSICHT",
        "plugin_details": "PLUGIN-DETAILS  |  OFFIZIELLE QUELLE",
        "uninstall_kicker": "DEINSTALLATIONS-MANAGER",
        "hint_main": "OK: Öffnen / Installieren  |  MENU: Löschen / Sprache / Farbe / Skin",
        "hint_uninstall": "OK / GRÜN: Auswahl entfernen  |  ROT: Zurück",
        "cloud_synced": "Cloud-Synchronisiert",
        "direct_sources": "Direkte offizielle Quellen",
        "plugins_avail": "Verfügbare Plugins: %d",
        "source_mode": "Quelle: Offizielles Auto-Update",
        "compat": "Kompatibilität: Alle OE2.0 & DreamOS Images",
        "dev_label": "Entwickler: %s",
        "ver_size": "Version: v%s   |   Größe: %s",
        "fmt_label": "Format: %s",
        "status_line": "Edition: %s v%s\nAuto-Update: Aktiv (%s)\nTheme: %s | Sprache: %s",
        "cat_all": "Alle Plugins — Offizielle Quellen",
        "cat_panels": "Panels & Stores (AJPanel / Lululla / ElieSat / Ciefp...)",
        "cat_plugins_hub": "Plugin-Sammlung (SkyBlue Display, HbbTV, Acherone, ESChColor, Quran...)",
        "cat_images": "Enigma2 Images (TeamBlue / SatDreamGR / Dream-Elite / EGAMI / OpenATV...)",
        "cat_multiboot": "MultiBoot (NeoBoot 9 Versionen / BarryAllen / EGAMI Boot / OpenMultiboot)",
        "cat_channels": "Senderlisten (Ciefp / Morph883 / Vhannibal / MOHAMED_OS / Novaler)",
        "cat_bootlogos": "Bootlogos 4K (BootLogoSwapper / ElieSat / Sport / Natur / Ramadan)",
        "cat_backup": "Backup & Fertige Backups (SuperBackupImages / OpenATV / EGAMI / PurE2)",
        "cat_softcams": "Softcams, BISS & Keys (Ciefp OSCam Editor / BissFeedAutoKey / SoftCam)",
        "cat_iptv": "IPTV & Stalker (ES IPTV / HasBahCa / JediMakerXtream / XCplugin...)",
        "cat_sports_media": "Sport & Live Score (FootOnsat / SkyBlue Football / Live Score / E2iPlayer)",
        "cat_epg_subtitles": "Untertitel & EPG-Pakete (EPGImport, EPGTranslator, SubSupport Pro, Translate AI...)",
        "cat_skins": "FullHD & 4K Skins (Luka-FHD, Maxy Pro FHD, HD Glass 17, KravenHD, Fury...)",
        "cat_system_tools": "System-Tools (Mount Manager, E2 Doctor, WireGuard VPN...)",
        "cat_picons_feeds": "Picons & Feeds (E2Picons, ciefp, Ch Logo, Raed Black/White)",
        "cat_doctor": "Plugin-Gesundheitsscan & Auto-Reparatur (Geräte-Check)",
        "cat_doctor_desc": "Prüft ALLE installierten Plugins auf dem Receiver: zeigt Defekt, Gestoppt (mit genauem Grund) oder OK und repariert fehlende Dateien & Python-Pakete automatisch.",
        "doctor_kicker": "PLUGIN-SCANNER  |  AUTO-REPARATUR",
        "doctor_title": "Geräte-Plugin-Scan — Defekt: %d | Gestoppt: %d | OK: %d",
        "doctor_repair": "Reparieren",
        "doctor_repair_all": "Alle reparieren",
        "doctor_hint": "OK / GRÜN: Auswahl reparieren  |  GELB: Alle reparieren  |  ROT: Zurück",
        "d_healthy": "OK",
        "d_stopped": "GESTOPPT",
        "d_broken": "DEFEKT",
        "d_empty": "Keine installierten Plugins in Enigma2 gefunden.",
        "d_confirm_one": "Auto-Reparatur starten für Plugin:\n\n%s\nStatus: %s\nGrund: %s\nLösung: %s",
        "d_confirm_all": "%d Plugin(s) mit Problemen gefunden (%d Defekt, %d Gestoppt).\n\nALLE Probleme jetzt automatisch reparieren?",
        "d_all_ok": "Alle %d installierten Plugins sind OK! Keine Reparatur nötig.",
        "cat_uninstall": "Deinstallations-Manager (Plugins / Emus / Skins / Ordner)",
        "cat_uninstall_desc": "Entferne sicher jedes installierte Plugin, Softcam/Emu, Skin, Paket oder manuelle Ordner direkt vom Receiver.",
        "uninstall_title": "Deinstallations-Manager — Kategorie wählen",
        "uninstall_list_title": "Installierte Elemente auf Receiver (%d)",
        "u_all": "Alle installierten Plugins, Emus, Skins & Ordner",
        "u_plugins": "Installierte Plugins & Erweiterungen",
        "u_softcams": "Installierte Softcams & Emus (OSCam / NCam / CCcam...)",
        "u_skins": "Installierte Skins (FHD / 4K)",
        "u_other": "Weitere installierte Pakete (Feeds / Tools)",
        "u_manual": "Manuelle Ordner & Binaries (/Extensions, /skins, /usr/bin)",
        "u_empty": "Keine entfernbaren Elemente gefunden.",
        "u_confirm": "Möchten Sie wirklich dauerhaft entfernen?\n\n%s\nTyp: %s\nZiel: %s\n\nKann nicht rückgängig gemacht werden.",
        "u_console_title": "mizou1984 Deinstaller — Entferne %s",
        "u_type_pkg": "Systempaket (%s)",
        "u_type_dir": "Plugin- / Skin-Ordner",
        "u_type_bin": "Softcam- / Emu-Binary",
        "menu_title": "mizou1984 Panel Einstellungen & System-Tools",
        "m_doctor": "1. Plugin-Gesundheitsscan & Auto-Reparatur",
        "m_uninstall": "2. Deinstallations-Manager (Plugins / Emus / Skins)",
        "m_quick_filter": "3. Schnellfilter (A-Z / Skins / IPTV / Koran)",
        "m_ram_boost": "4. RAM & Cache Booster (Speicher freigeben)",
        "m_clean_junk": "5. Temp, Cache & Crash-Logs bereinigen (Flash frei)",
        "m_lang": "6. Panel-Sprache  [%s]",
        "m_theme": "7. Panel-Farbthema  [%s]",
        "m_layout": "8. Panel-Skin-Layout  [%s]",
        "m_update": "9. Store-Update prüfen",
        "m_upgrade": "10. System-Feed Upgrade (opkg / apt)",
        "m_restart_gui": "11. Enigma2 GUI neu starten",
        "m_about": "12. Über mizou1984 Store",
        "choose_lang": "Panel-Sprache auswählen",
        "choose_theme": "Panel-Farbthema wählen (Sofort aktiv)",
        "choose_layout": "Panel-Skin-Layout wählen (Sofort aktiv)",
        "choose_filter": "Schnellfilter — Plugins anzeigen",
        "filter_title": "Filter: %s (%d)",
        "restart_confirm": "Enigma2 Oberfläche (GUI) jetzt neu starten?",
        "up_to_date": "mizou1984 Store v%s ist aktuell.",
        "unreachable": "Update-Server nicht erreichbar.\nBitte Internetverbindung prüfen.",
        "upd_avail": "Neues mizou1984 Store Update v%s verfügbar!",
        "whats_new": "Neu in v%s:",
        "upd_ask": "Jetzt aktualisieren?",
        "flash_free_lbl": "Flash: %.1f MB",
        "flash_low_lbl": "WENIG FLASH: %.1f MB!",
        "ram_free_lbl": "RAM: %.0f MB",
        "flash_low_warn": "WARNUNG: Wenig interner Flash-Speicher!\n\nFreier Speicher: %.1f MB  (Empfohlen mindestens: %d MB)\nZiel: %s\n\nEine Installation kann den Flash füllen und einen Absturz (Crash) verursachen.\nTrotzdem fortfahren?",
        "ver_live_tag": "LIVE",
        "hub_home_title": "mizou1984 Hauptzentrale (%d Geprüfte Plugins)",
        "hub_addons": "01. Plugins, Panels, Softcams & IPTV",
        "hub_addons_desc": "Panels, Plugin-Sammlung, Softcams & BISS, IPTV/Stalker Player, Sport & Live Score, Untertitel & EPG.",
        "hub_visuals": "02. Skins 4K, Senderlisten, Picons & Bootlogos",
        "hub_visuals_desc": "FullHD & 4K Skins, Senderlisten (Ciefp, Morph883, Vhannibal), Picons & 4K Bootlogos.",
        "hub_system": "03. Images, MultiBoot, Backup & System-Tools",
        "hub_system_desc": "Offizielle Enigma2 Images, MultiBoot (NeoBoot, BarryAllen), Fertige Backups & System-Tools.",
        "hub_crash": "04. AI Crash Log Doctor  (Grün/Blau-Screen Analyse)",
        "hub_crash_desc": "Liest automatisch das letzte Crash-Log, erkennt das defekte Plugin/Skin/Modul in einfacher Sprache und bietet 1-Klick-Reparatur.",
        "hub_cleaner": "05. Deep Orphan Cleaner  (Tiefenreinigung Flash)",
        "hub_cleaner_desc": "Entfernt ungenutzte Sprachen (behält AR/EN/FR), verwaiste Picons außerhalb lamedb, alte XtraEvent-Poster & Plugin-Reste.",
        "hub_care": "06. Systempflege & Deinstallation  (Doctor / RAM)",
        "hub_care_desc": "Plugin-Gesundheitsscan, Deinstallations-Manager, RAM-Booster & Schnellfilter.",
        "crash_kicker": "AI CRASH LOG DOCTOR  |  AUTO-DIAGNOSE",
        "crash_title": "AI Crash Log Doctor — %d Crash-Log(s) analysiert",
        "crash_fix_btn": "Reparieren",
        "crash_ai_btn": "Neu scannen",
        "crash_hint": "OK / GRÜN: Direkt reparieren  |  GELB: Neu scannen  |  ROT: Zurück",
        "crash_none": "Keine Crash-Logs gefunden! Dein Receiver läuft stabil.",
        "cleaner_kicker": "DEEP ORPHAN CLEANER  |  FLASH-TIEFENREINIGUNG",
        "cleaner_title": "Deep Orphan Cleaner — Freigebbar: %.2f MB (%d Elemente)",
        "cleaner_run_btn": "Bereinigen",
        "cleaner_all_btn": "ALLES bereinigen",
        "cleaner_hint": "OK / GRÜN: Auswahl bereinigen  |  GELB: Alles bereinigen  |  ROT: Zurück",
        "care_title": "Systempflege & Wartungszentrale",
        "care_ram": "RAM & Cache Booster (Speicher freigeben)",
        "care_filter": "Schnellfilter (A-Z / IPTV / Skins / Sport)",
        "m_crash_doctor": "0. AI Crash Log Doctor (Grün/Blau-Screen Fix)",
        "m_deep_cleaner": "0B. Deep Orphan Cleaner (Flash-Tiefenreinigung)",
        "batch_install": "Stapel Installieren (%d)",
        "batch_remove": "Stapel Löschen (%d)",
        "hint_batch": "0/INFO: Auswahl [v] (%d)  |  GRÜN: Stapel starten  |  MENU: Optionen",
        "m_batch_toggle": "0A. Aktuelles Element wählen [v]",
        "m_batch_all": "0B. Alle in Kategorie wählen",
        "m_batch_clear": "0C. Auswahl aufheben (%d)",
        "m_batch_run": "0D. Stapel ausführen (%d gewählt)",
        "m_bg_task": "0F. Laufende Hintergrundaufgabe anzeigen",
        "m_auto_picons": "0G. Auto-Picon Studio (Für Ihre Satelliten)",
        "post_install_gui_ask": "%s erfolgreich installiert!\n\nManche Panels und Plugins benötigen einen Enigma2 GUI-Neustart, um sofort zu erscheinen.\n\nEnigma2 GUI jetzt neu starten (~10 Sek.)?",
        "family_editions": "%d Versionen",
        "family_kicker": "MEHRERE VERSIONEN  |  OK ZUM ÖFFNEN",
        "family_count_meta": "Enthaltene Versionen: %d",
        "family_open_hint": "OK drücken, um alle Versionen anzuzeigen",
        "family_batch_msg": "Bitte zuerst diesen Ordner mit OK öffnen, um einzelne Versionen zu wählen.",
        "family_list_title": "%s — Alle Versionen (%d)",
    },
}

PANEL_HUBS = [
    ("addons_hub", "hub_addons", "hub_addons_desc", ["panels", "plugins_hub", "softcams", "iptv", "sports_media", "epg_subtitles"]),
    ("visuals_hub", "hub_visuals", "hub_visuals_desc", ["skins", "channels", "picons_feeds", "bootlogos"]),
    ("system_hub", "hub_system", "hub_system_desc", ["images", "multiboot", "backup", "system_tools"]),
]

CATEGORIES = [
    ("all", "cat_all", "Browse all verified Enigma2 plugins from top developers with live official source installation."),
    ("panels", "cat_panels", "AJPanel, Plugins Panel (Lululla), TunisiaSat (TSpanel), SatVenus, ElieSat, EnigmaPlay, SkyBlue, Ciefp, Levi45, AIO, Linuxsat & DreamSat."),
    ("plugins_hub", "cat_plugins_hub", "Sky Blue Display Studio, HbbTV, Acherone Script, ESChColor, Quran Reader - mizouh (v3.3.0), XtraEvent Suite, Screen Grab, IPtoSAT, Weather, SkyBlue Team & more."),
    ("images", "cat_images", "Official Enigma2 Images Live Browser: TeamBlue 7.6, SatDreamGR 8, Dream-Elite 7.1, EGAMI, OpenPLi, OpenBH, BlackHole, OpenATV, HDSatelit, Hyperion zukonMOD, OpenSPA, OpenViX, PurE2, OpenHDF & OpenDroid."),
    ("multiboot", "cat_multiboot", "MultiBoot Managers: NeoBoot (9 Editions: Official gutosie, v9.65 Mod ElSafty, v9.62, v9.60, v9.58-r3, E2Turk, LEA, Duo4K), BarryAllen (DreamOS & Universal), EGAMI Boot & OpenMultiboot."),
    ("channels", "cat_channels", "Top Enigma2 Channel Lists & Motor Settings: Ciefp Settings & Panel, Morpheus883 Pro, Vhannibal Italian & Autosetting, MOHAMED_OS, Novaler Motor & GioppyGio."),
    ("bootlogos", "cat_bootlogos", "Bootlogo Managers & 4K Packs: BootLogoSwapper, Advanced Bootlogo, ElieSat Special 4K, Euro Football Sports, Nature 4K, City Night, Moon Space, Ramadan Islamic, Smart Minimal & Kids."),
    ("backup", "cat_backup", "Full Backup & Ready Tested Backups: SuperBackupImages Hub, Ready Tested Backups (OpenATV 7.6 / 7.5.1, EGAMI 11, PurE2 7.4), Instant All-in-One Backup, Full Image, Channels, Emus & Restore."),
    ("softcams", "cat_softcams", "Ciefp OSCam Editor, E2BissKeyEditor, BissFeedAutoKey (v2.8), SoftCam.Key Updaters (MOHAMED_OS / Pulse), OSCam, NCam, CCcam Adder, FreeServer, Simple Zoom, KeyAdder & more."),
    ("iptv", "cat_iptv", "ES IPTV Player (EStalker), HasBahCa IPTV, JediMakerXtream (v6.40), XCplugin IPTV, SkyBlue Player, XStreamity, XKlass, BouquetMakerXtream, MultiStalker Pro, E2m3u2bouquet & Vavoo."),
    ("sports_media", "cat_sports_media", "FootOnsat (v2.2), Sky Blue Football Events (FootScores), Live Score (LiveMatch), E2iPlayer VOD library & YouTube-E2 4K."),
    ("epg_subtitles", "cat_epg_subtitles", "EPGImport, EPGTranslator, EPG Grabber (ziko), SubSupport, SubSupport Pro, Translate AI, Sky Blue Subtitle E2, Ciefp OpenSubtitles and Rytec EPG XMLTV."),
    ("skins", "cat_skins", "Luka-FHD, Maxy Pro FHD, HD Glass 17 (v9.50), KravenHD (v7.6.0), KravenFHD (v7.0.3), Fury-FHD (v9.0), MohammedSkin FHD, Aglare-FHD, NitroAdvanceFHD, Slyk Q/Onyx & more."),
    ("system_tools", "cat_system_tools", "Mount Manager (v3.12), E2 Doctor, Dish Pointer, Internet SpeedTest, WireGuard VPN, RaedQuickSignal, ServiceApp Exteplayer3 & CacheFlush."),
    ("picons_feeds", "cat_picons_feeds", "E2Picons (E2Piconizer), Ch Logo Changer, ciefp Picon Manager, Picon Updater, Raed Black & White Picons, Chocholousek Picons & MOHAMED_OS Feed."),
]

PLUGIN_CATALOG = [
    {
        "id": "backup-all-in-one-now",
        "name": "[Backup] All-in-One Backup (Channels + Emus + Subs + Settings)",
        "developer": "ElieSat (إيلي سات)",
        "category": "backup",
        "family": "",
        "family_title": "",
        "version": "Built-In",
        "size": "Instant",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "[Backup] All-in-One Backup (Channels + Emus + Subs + Settings) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "DIR=/media/hdd/mizou1984_backups; [ -d /media/hdd ] || DIR=/media/usb/mizou1984_backups; [ -d /media/hdd ] || [ -d /media/usb ] || DIR=/tmp/mizou1984_backups; mkdir -p \"$DIR\"; TS=$(date +%Y%m%d_%H%M); OUT=\"$DIR/mizou_all_backup_$TS.tar.gz\"; opkg list-installed > /etc/enigma2/installed_packages.txt 2>/dev/null || true; tar -czf \"$OUT\" /etc/enigma2 /etc/tuxbox/config /usr/keys /var/keys /etc/CCcam.cfg /etc/mizou1984_store 2>/dev/null || true; ls -lh \"$OUT\" && echo \"[mizou1984] ALL-IN-ONE BACKUP SAVED TO $OUT\"",
        "cmd_dpkg": "DIR=/media/hdd/mizou1984_backups; [ -d /media/hdd ] || DIR=/media/usb/mizou1984_backups; [ -d /media/hdd ] || [ -d /media/usb ] || DIR=/tmp/mizou1984_backups; mkdir -p \"$DIR\"; TS=$(date +%Y%m%d_%H%M); OUT=\"$DIR/mizou_all_backup_$TS.tar.gz\"; tar -czf \"$OUT\" /etc/enigma2 /etc/tuxbox/config /usr/keys /var/keys /etc/CCcam.cfg /etc/mizou1984_store 2>/dev/null || true; ls -lh \"$OUT\" && echo \"[mizou1984] ALL-IN-ONE BACKUP SAVED TO $OUT\"",
        "restart": False,
    },
    {
        "id": "backup-channels-now",
        "name": "[Backup] Channels & Bouquets Backup (باك اب القنوات)",
        "developer": "ElieSat (إيلي سات)",
        "category": "backup",
        "family": "",
        "family_title": "",
        "version": "Built-In",
        "size": "Instant",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "[Backup] Channels & Bouquets Backup (باك اب القنوات) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "DIR=/media/hdd/mizou1984_backups; [ -d /media/hdd ] || DIR=/media/usb/mizou1984_backups; [ -d /media/hdd ] || [ -d /media/usb ] || DIR=/tmp/mizou1984_backups; mkdir -p \"$DIR\"; TS=$(date +%Y%m%d_%H%M); OUT=\"$DIR/mizou_channels_$TS.tar.gz\"; tar -czf \"$OUT\" /etc/enigma2/lamedb* /etc/enigma2/*.tv /etc/enigma2/*.radio /etc/enigma2/bouquets.* /etc/enigma2/blacklist /etc/enigma2/whitelist /etc/tuxbox/satellites.xml 2>/dev/null || true; ls -lh \"$OUT\" && echo \"[mizou1984] CHANNELS BACKUP SAVED TO $OUT\"",
        "cmd_dpkg": "DIR=/media/hdd/mizou1984_backups; [ -d /media/hdd ] || DIR=/media/usb/mizou1984_backups; [ -d /media/hdd ] || [ -d /media/usb ] || DIR=/tmp/mizou1984_backups; mkdir -p \"$DIR\"; TS=$(date +%Y%m%d_%H%M); OUT=\"$DIR/mizou_channels_$TS.tar.gz\"; tar -czf \"$OUT\" /etc/enigma2/lamedb* /etc/enigma2/*.tv /etc/enigma2/*.radio /etc/enigma2/bouquets.* /etc/enigma2/blacklist /etc/enigma2/whitelist /etc/tuxbox/satellites.xml 2>/dev/null || true; ls -lh \"$OUT\" && echo \"[mizou1984] CHANNELS BACKUP SAVED TO $OUT\"",
        "restart": False,
    },
    {
        "id": "backup-emus-subs-now",
        "name": "[Backup] Emus & Subscriptions Backup (الاشتراكات والإيمو)",
        "developer": "ElieSat (إيلي سات)",
        "category": "backup",
        "family": "",
        "family_title": "",
        "version": "Built-In",
        "size": "Instant",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "[Backup] Emus & Subscriptions Backup (الاشتراكات والإيمو) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "DIR=/media/hdd/mizou1984_backups; [ -d /media/hdd ] || DIR=/media/usb/mizou1984_backups; [ -d /media/hdd ] || [ -d /media/usb ] || DIR=/tmp/mizou1984_backups; mkdir -p \"$DIR\"; TS=$(date +%Y%m%d_%H%M); OUT=\"$DIR/mizou_emus_subs_$TS.tar.gz\"; tar -czf \"$OUT\" /etc/tuxbox/config /usr/keys /var/keys /etc/CCcam.cfg /etc/enigma2/xstreamity /etc/enigma2/jediplaylists /etc/enigma2/MultiStalkerPro.json /etc/enigma2/iptosat.json /etc/enigma2/e2m3u2bouquet 2>/dev/null || true; ls -lh \"$OUT\" && echo \"[mizou1984] EMUS & SUBSCRIPTIONS BACKUP SAVED TO $OUT\"",
        "cmd_dpkg": "DIR=/media/hdd/mizou1984_backups; [ -d /media/hdd ] || DIR=/media/usb/mizou1984_backups; [ -d /media/hdd ] || [ -d /media/usb ] || DIR=/tmp/mizou1984_backups; mkdir -p \"$DIR\"; TS=$(date +%Y%m%d_%H%M); OUT=\"$DIR/mizou_emus_subs_$TS.tar.gz\"; tar -czf \"$OUT\" /etc/tuxbox/config /usr/keys /var/keys /etc/CCcam.cfg /etc/enigma2/xstreamity /etc/enigma2/jediplaylists /etc/enigma2/MultiStalkerPro.json /etc/enigma2/iptosat.json /etc/enigma2/e2m3u2bouquet 2>/dev/null || true; ls -lh \"$OUT\" && echo \"[mizou1984] EMUS & SUBSCRIPTIONS BACKUP SAVED TO $OUT\"",
        "restart": False,
    },
    {
        "id": "backup-full-image-now",
        "name": "[Backup] Full Image Backup (الصورة كاملة)",
        "developer": "ElieSat (إيلي سات)",
        "category": "backup",
        "family": "",
        "family_title": "",
        "version": "Built-In",
        "size": "Instant",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "[Backup] Full Image Backup (الصورة كاملة) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "if [ -x /usr/lib/enigma2/python/Plugins/Extensions/BackupSuite/backup.sh ]; then sh /usr/lib/enigma2/python/Plugins/Extensions/BackupSuite/backup.sh hdd; else echo \"[mizou1984] Installing BackupSuite for Full Image Backup...\"; wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/backupsuite/backupsuite.sh -O - | /bin/sh; fi",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/backupsuite/backupsuite.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "backup-jakitaki-pack-hub",
        "name": "[JAKITAKI Backup] Full Tested Image Pack (OpenATV / OpenBH / OpenPLi / PurE2)",
        "developer": "JAKITAKI (Pro E2 Backups)",
        "category": "backup",
        "family": "jakitaki-backups",
        "family_title": "JAKITAKI Backups (All Editions)",
        "version": "2026-Pro",
        "size": "Curated Pack",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "[JAKITAKI Backup] Full Tested Image Pack (OpenATV / OpenBH / OpenPLi / PurE2) by JAKITAKI (Pro E2 Backups) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpsettingsMotor/main/installer.sh -O - | /bin/sh && wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/AMAJamry/AJPanel/main/installer.sh -O - | /bin/sh && wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/MOHAMED19OS/Enigma2_Store/main/SoftCam/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpsettingsMotor/main/installer.sh -O - | /bin/sh && wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/AMAJamry/AJPanel/main/installer.sh -O - | /bin/sh && wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/MOHAMED19OS/Enigma2_Store/main/SoftCam/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "backup-jakitaki-openatv-openbh",
        "name": "[JAKITAKI Edition] OpenATV / OpenBH Ready Multimedia & ICam Pack",
        "developer": "JAKITAKI (Pro E2 Backups)",
        "category": "backup",
        "family": "jakitaki-backups",
        "family_title": "JAKITAKI Backups (All Editions)",
        "version": "7.6-JKT",
        "size": "Ready Pack",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openatv","openbh","egami","pure2","openspa"],
        "description": "[JAKITAKI Edition] OpenATV / OpenBH Ready Multimedia & ICam Pack by JAKITAKI (Pro E2 Backups) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/images/-/raw/main/atv-alfa7.6/backup-7.6.sh -O - | /bin/sh && wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/kiddac/XStreamity/master/XStreamity/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/images/-/raw/main/atv-alfa7.6/backup-7.6.sh -O - | /bin/sh && wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/kiddac/XStreamity/master/XStreamity/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "backup-pavel-ciefp-hub",
        "name": "[Pavel Čief Backup] Ciefp Complete Settings, Plugins & MultiSat Pack",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "backup",
        "family": "ciefp-backups",
        "family_title": "Pavel Čief (ciefp) Backups",
        "version": "2026-Ciefp",
        "size": "Curated Pack",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "[Pavel Čief Backup] Ciefp Complete Settings, Plugins & MultiSat Pack by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpSettingsDownloader/main/installer.sh -O - | /bin/sh && wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpPlugins/main/installer.sh -O - | /bin/sh && wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpsettingsMotor/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpSettingsDownloader/main/installer.sh -O - | /bin/sh && wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpPlugins/main/installer.sh -O - | /bin/sh && wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpsettingsMotor/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "backup-pavel-ciefp-openpli-atv",
        "name": "[Pavel Čief Edition] Ciefp OpenPLi / OpenATV Ready Setup & OSCam Pack",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "backup",
        "family": "ciefp-backups",
        "family_title": "Pavel Čief (ciefp) Backups",
        "version": "9.2-Ciefp",
        "size": "Ready Pack",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openpli","openatv","egami","openbh","openvix"],
        "description": "[Pavel Čief Edition] Ciefp OpenPLi / OpenATV Ready Setup & OSCam Pack by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpsettingsMotor/main/installer.sh -O - | /bin/sh && wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpOscamEditor/main/installer.sh -O - | /bin/sh && wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpPlugins/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpsettingsMotor/main/installer.sh -O - | /bin/sh && wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpOscamEditor/main/installer.sh -O - | /bin/sh && wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpPlugins/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "backup-ready-egami-11",
        "name": "[Ready Backup] EGAMI 11.0 Full Tested Backup (ElieSat)",
        "developer": "ElieSat (إيلي سات)",
        "category": "backup",
        "family": "ready-backups",
        "family_title": "Ready Tested Backups (ElieSat)",
        "version": "11.0",
        "size": "Ready Pack",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["egami"],
        "description": "[Ready Backup] EGAMI 11.0 Full Tested Backup (ElieSat) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/images/-/raw/main/egami-11/backup.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/images/-/raw/main/egami-11/backup.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "backup-ready-openatv-settings",
        "name": "[Ready Backup] OpenATV 7.5 Complete Settings & Tweaks Pack",
        "developer": "ElieSat (إيلي سات)",
        "category": "backup",
        "family": "ready-backups",
        "family_title": "Ready Tested Backups (ElieSat)",
        "version": "7.5-Pro",
        "size": "Ready Pack",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openatv"],
        "description": "[Ready Backup] OpenATV 7.5 Complete Settings & Tweaks Pack by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/images/-/raw/main/openatv/openatv-7.5-settings.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/images/-/raw/main/openatv/openatv-7.5-settings.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "backup-ready-openatv-751",
        "name": "[Ready Backup] OpenATV 7.5.1 Full Tested Backup (ElieSat)",
        "developer": "ElieSat (إيلي سات)",
        "category": "backup",
        "family": "ready-backups",
        "family_title": "Ready Tested Backups (ElieSat)",
        "version": "7.5.1",
        "size": "Ready Pack",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openatv"],
        "description": "[Ready Backup] OpenATV 7.5.1 Full Tested Backup (ElieSat) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/images/-/raw/main/atv-alfa7.6/backup-7.5.1.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/images/-/raw/main/atv-alfa7.6/backup-7.5.1.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "backup-ready-openatv-76",
        "name": "[Ready Backup] OpenATV 7.6 Full Tested Backup (ElieSat)",
        "developer": "ElieSat (إيلي سات)",
        "category": "backup",
        "family": "ready-backups",
        "family_title": "Ready Tested Backups (ElieSat)",
        "version": "7.6-Alfa",
        "size": "Ready Pack",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openatv"],
        "description": "[Ready Backup] OpenATV 7.6 Full Tested Backup (ElieSat) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/images/-/raw/main/atv-alfa7.6/backup-7.6.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/images/-/raw/main/atv-alfa7.6/backup-7.6.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "backup-ready-pure2-74",
        "name": "[Ready Backup] PurE2 7.4 Full Tested Backup (ElieSat)",
        "developer": "ElieSat (إيلي سات)",
        "category": "backup",
        "family": "ready-backups",
        "family_title": "Ready Tested Backups (ElieSat)",
        "version": "7.4",
        "size": "Ready Pack",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["pure2"],
        "description": "[Ready Backup] PurE2 7.4 Full Tested Backup (ElieSat) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/images/-/raw/main/pure-7.4/backup.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/images/-/raw/main/pure-7.4/backup.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "super-backup-images",
        "name": "[Ready Backups Hub] SuperBackupImages (All Images)",
        "developer": "ElieSat (إيلي سات)",
        "category": "backup",
        "family": "",
        "family_title": "",
        "version": "3.0",
        "size": "1.8 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "[Ready Backups Hub] SuperBackupImages (All Images) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emilnabil/download-plugins/main/SuperBackupImages/SuperBackupImages.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emilnabil/download-plugins/main/SuperBackupImages/SuperBackupImages.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "backup-restore-now",
        "name": "[Restore] Restore Saved Backup (استعادة نسخة احتياطية)",
        "developer": "ElieSat (إيلي سات)",
        "category": "backup",
        "family": "",
        "family_title": "",
        "version": "Built-In",
        "size": "Instant",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "[Restore] Restore Saved Backup (استعادة نسخة احتياطية) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "LATEST=$(ls -t /media/hdd/mizou1984_backups/*.tar.gz /media/usb/mizou1984_backups/*.tar.gz /tmp/mizou1984_backups/*.tar.gz 2>/dev/null | head -n 1); if [ -n \"$LATEST\" ]; then echo \"[mizou1984] Restoring $LATEST ...\"; tar -xzf \"$LATEST\" -C / && echo \"[mizou1984] RESTORE COMPLETE! Restart Enigma2 GUI.\"; else echo \"[mizou1984] No backup archives found yet.\"; fi",
        "cmd_dpkg": "LATEST=$(ls -t /media/hdd/mizou1984_backups/*.tar.gz /media/usb/mizou1984_backups/*.tar.gz /tmp/mizou1984_backups/*.tar.gz 2>/dev/null | head -n 1); if [ -n \"$LATEST\" ]; then echo \"[mizou1984] Restoring $LATEST ...\"; tar -xzf \"$LATEST\" -C / && echo \"[mizou1984] RESTORE COMPLETE! Restart Enigma2 GUI.\"; else echo \"[mizou1984] No backup archives found yet.\"; fi",
        "restart": True,
    },
    {
        "id": "acherone-script",
        "name": "Acherone Script (Acherone Multi-Tool Script)",
        "developer": "ElieSat (إيلي سات)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "2.0",
        "size": "1.2 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Acherone Script (Acherone Multi-Tool Script) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/acherone/acherone.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/acherone/acherone.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "advanced-bootlogo",
        "name": "Advanced Bootlogo Manager",
        "developer": "ElieSat (إيلي سات)",
        "category": "bootlogos",
        "family": "",
        "family_title": "",
        "version": "1.0",
        "size": "2.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Advanced Bootlogo Manager by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/advancedbootlogo/advancedbootlogo.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/advancedbootlogo/advancedbootlogo.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "aglare-fhd",
        "name": "Aglare-FHD Skin",
        "developer": "Madhouse & DreamSat",
        "category": "skins",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "6.8 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openatv","openpli","openbh","egami","pure2","openspa","openvix","satdreamgr"],
        "description": "Aglare-FHD Skin by Madhouse & DreamSat — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/aglare-fhd/aglare-fhd.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/aglare-fhd/aglare-fhd.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ai-subtitle",
        "name": "AI Subtitle (AISubtitles)",
        "developer": "ElieSat (إيلي سات)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "3.2.0",
        "size": "1.9 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "AI Subtitle (AISubtitles) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/aisubtitles/aisubtitles.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/aisubtitles/aisubtitles.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ai-fury",
        "name": "AIFury (AI EPG Translator & Tools)",
        "developer": "Islam Salama (Fury Team)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "2.5",
        "size": "1.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "AIFury (AI EPG Translator & Tools) by Islam Salama (Fury Team) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "aio-panel",
        "name": "AIO Panel v18.2.1 (All-In-One)",
        "developer": "OliOli2013 (AIO Panel)",
        "category": "panels",
        "family": "",
        "family_title": "",
        "version": "18.2.1",
        "size": "2.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "AIO Panel v18.2.1 (All-In-One) by OliOli2013 (AIO Panel) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "rm -f /tmp/panelaio.ipk && (wget --no-check-certificate -q -O /tmp/panelaio.ipk https://github.com/OliOli2013/PanelAIO-Plugin/releases/download/18.2.1/enigma2-plugin-extensions-panelaio_18.2.1_all.ipk || curl -fsSLk -o /tmp/panelaio.ipk https://github.com/OliOli2013/PanelAIO-Plugin/releases/download/18.2.1/enigma2-plugin-extensions-panelaio_18.2.1_all.ipk || wget --no-check-certificate -q -O /tmp/panelaio.ipk https://raw.githubusercontent.com/OliOli2013/PanelAIO-Plugin/main/release/enigma2-plugin-extensions-panelaio_18.2.1_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/panelaio.ipk && rm -f /tmp/panelaio.ipk",
        "cmd_dpkg": "rm -f /tmp/panelaio.deb && (wget --no-check-certificate -q -O /tmp/panelaio.deb https://github.com/OliOli2013/PanelAIO-Plugin/releases/download/18.2.1/enigma2-plugin-extensions-panelaio_18.2.1_all.deb || curl -fsSLk -o /tmp/panelaio.deb https://github.com/OliOli2013/PanelAIO-Plugin/releases/download/18.2.1/enigma2-plugin-extensions-panelaio_18.2.1_all.deb || wget --no-check-certificate -q -O /tmp/panelaio.deb https://raw.githubusercontent.com/OliOli2013/PanelAIO-Plugin/main/release/enigma2-plugin-extensions-panelaio_18.2.1_all.deb) && dpkg -i --force-overwrite /tmp/panelaio.deb && apt-get -f install -y && rm -f /tmp/panelaio.deb",
        "restart": True,
    },
    {
        "id": "ajpanel",
        "name": "AJPanel",
        "developer": "biko & A.J. (AJPanel)",
        "category": "panels",
        "family": "",
        "family_title": "",
        "version": "10.8.5",
        "size": "1.8 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "AJPanel by biko & A.J. (AJPanel) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/ajpanel/ajpanel.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/ajpanel/ajpanel.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "alayer-plugin",
        "name": "Alayer (Alaire)",
        "developer": "ElieSat (إيلي سات)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "1.2",
        "size": "1.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Alayer (Alaire) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/alajre/alajre.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/alajre/alajre.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "alternative-softcam-manager",
        "name": "Alternative SoftCam Manager",
        "developer": "Saiedf & IET5 Team",
        "category": "softcams",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "410 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Alternative SoftCam Manager by Saiedf & IET5 Team — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Saiedf/alternativesoftcammanager/main/installer_alternativesoftcammanager_auto.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Saiedf/alternativesoftcammanager/main/installer_alternativesoftcammanager_auto.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ansite-plugin",
        "name": "Ansite",
        "developer": "MOHAMED_OS",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "980 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Ansite by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/ansite/ansite.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/ansite/ansite.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "arabicsavior",
        "name": "ArabicSavior",
        "developer": "fairbird (رائد)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "2.5",
        "size": "420 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "ArabicSavior by fairbird (رائد) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/fairbird/ArabicSavior/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/fairbird/ArabicSavior/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "image-areadeltasat",
        "name": "AreaDeltaSat 10.3 (Live Multi-Box ZIP)",
        "developer": "HD Satelit & PKTeam zukonMOD",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "10.3-r22",
        "size": "Live Mirror",
        "py": ["py3"],
        "arch": ["arm","aarch64"],
        "images": "all",
        "description": "AreaDeltaSat 10.3 (Live Multi-Box ZIP) by HD Satelit & PKTeam zukonMOD — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "echo \"[mizou1984] Browse AreaDeltaSat directly inside mizou1984 Store -> Images\"",
        "cmd_dpkg": "echo \"[mizou1984] Browse AreaDeltaSat directly inside mizou1984 Store -> Images\"",
        "restart": False,
    },
    {
        "id": "artemis-fhd-vuplus7",
        "name": "Artemis FHD (Vuplus7 OpenATV)",
        "developer": "Emil Nabil (Emil237)",
        "category": "skins",
        "family": "artemis-fhd",
        "family_title": "Artemis FHD Skin (All Editions)",
        "version": "1.0",
        "size": "7.5 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openatv","egami","pure2"],
        "description": "Artemis FHD (Vuplus7 OpenATV) by Emil Nabil (Emil237) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "rm -f /tmp/artemis_vu7.ipk && wget -q \"--no-check-certificate\" -O /tmp/artemis_vu7.ipk https://raw.githubusercontent.com/emil237/skins-openatv/main/skin-artemis_By-Vuplus7_all.ipk && opkg install --force-overwrite --force-reinstall /tmp/artemis_vu7.ipk && rm -f /tmp/artemis_vu7.ipk",
        "cmd_dpkg": "rm -rf /tmp/artemis_vu7 && mkdir -p /tmp/artemis_vu7 && wget -q \"--no-check-certificate\" -O /tmp/artemis_vu7/s.ipk https://raw.githubusercontent.com/emil237/skins-openatv/main/skin-artemis_By-Vuplus7_all.ipk && (cd /tmp/artemis_vu7 && ar -x s.ipk && tar -xf data.tar.* -C /) && rm -rf /tmp/artemis_vu7",
        "restart": True,
    },
    {
        "id": "artemis-fhd-dragon",
        "name": "Artemis FHD Mod Dragon v8.5",
        "developer": "Emil Nabil (Emil237)",
        "category": "skins",
        "family": "artemis-fhd",
        "family_title": "Artemis FHD Skin (All Editions)",
        "version": "8.5",
        "size": "9.4 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openatv","egami","pure2","openbh"],
        "description": "Artemis FHD Mod Dragon v8.5 by Emil Nabil (Emil237) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emil237/skins-openatv/main/skins-artemis-mod-dragon_8.5.poster.backdrop.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emil237/skins-openatv/main/skins-artemis-mod-dragon_8.5.poster.backdrop.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "artemis-fhd-eliesat",
        "name": "Artemis FHD v6.3 (ElieSat Universal)",
        "developer": "ElieSat (إيلي سات)",
        "category": "skins",
        "family": "artemis-fhd",
        "family_title": "Artemis FHD Skin (All Editions)",
        "version": "6.3",
        "size": "8.2 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Artemis FHD v6.3 (ElieSat Universal) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/artemis/artemis.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/artemis/artemis.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "artemis-fhd-pli",
        "name": "Artemis FHD X-Mod H.Ahmed (OpenPLi)",
        "developer": "Hamdy Ahmed (Ham-ahmed)",
        "category": "skins",
        "family": "artemis-fhd",
        "family_title": "Artemis FHD Skin (All Editions)",
        "version": "2.0",
        "size": "8.0 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openpli","satdreamgr"],
        "description": "Artemis FHD X-Mod H.Ahmed (OpenPLi) by Hamdy Ahmed (Ham-ahmed) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/pli/artemisfhd-x-mod-h.ahmed-2.0.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/pli/artemisfhd-x-mod-h.ahmed-2.0.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "athantimes",
        "name": "AthanTimes",
        "developer": "fairbird (رائد)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "3.9",
        "size": "3.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "AthanTimes by fairbird (رائد) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/fairbird/AthanTimes/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/fairbird/AthanTimes/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "autobouquets-maker",
        "name": "AutoBouquetsMaker",
        "developer": "Lululla (Linuxsat)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "3.4",
        "size": "890 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "AutoBouquetsMaker by Lululla (Linuxsat) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "opkg install enigma2-plugin-systemplugins-autobouquetsmaker",
        "cmd_dpkg": "apt-get install -y enigma2-plugin-systemplugins-autobouquetsmaker",
        "restart": True,
    },
    {
        "id": "backup-flash",
        "name": "BackupFlash (Full Image & Online Flash)",
        "developer": "ElieSat (إيلي سات)",
        "category": "backup",
        "family": "",
        "family_title": "",
        "version": "9.5",
        "size": "1.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "BackupFlash (Full Image & Online Flash) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/backupflashe/backupflashe.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/backupflashe/backupflashe.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "backupsuite",
        "name": "BackupSuite (Full Image Backup)",
        "developer": "ElieSat (إيلي سات)",
        "category": "backup",
        "family": "",
        "family_title": "",
        "version": "3.0-r10",
        "size": "890 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "BackupSuite (Full Image Backup) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/backupsuite/backupsuite.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/backupsuite/backupsuite.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "barryallen",
        "name": "BarryAllen MultiBoot (DreamOS)",
        "developer": "ElieSat (إيلي سات)",
        "category": "multiboot",
        "family": "barryallen",
        "family_title": "BarryAllen MultiBoot (All Editions)",
        "version": "12.91-r1",
        "size": "2.4 MB",
        "py": ["py2","py3"],
        "arch": ["arm","aarch64","mips"],
        "images": ["dreamos"],
        "description": "BarryAllen MultiBoot (DreamOS) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/barryallen/barryallen.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/barryallen/barryallen.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "barryallen-emil",
        "name": "BarryAllen MultiBoot (Universal EmilNabil Edition)",
        "developer": "ElieSat (إيلي سات)",
        "category": "multiboot",
        "family": "barryallen",
        "family_title": "BarryAllen MultiBoot (All Editions)",
        "version": "12.91-Mod",
        "size": "3.6 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "BarryAllen MultiBoot (Universal EmilNabil Edition) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emilnabil/download-plugins/main/barryallen/barryallen.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emilnabil/download-plugins/main/barryallen/barryallen.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "biss-feed-auto-key",
        "name": "BissFeedAutoKey (Automatic BISS Feed Finder)",
        "developer": "ElieSat (إيلي سات)",
        "category": "softcams",
        "family": "",
        "family_title": "",
        "version": "2.8",
        "size": "1.2 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "BissFeedAutoKey (Automatic BISS Feed Finder) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/bissfeedautokey/bissfeedautokey.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/bissfeedautokey/bissfeedautokey.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "bitrate-viewer",
        "name": "BitrateViewer",
        "developer": "Lululla (Linuxsat)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "2.5",
        "size": "320 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "BitrateViewer by Lululla (Linuxsat) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "opkg install enigma2-plugin-extensions-bitrate || opkg install enigma2-plugin-extensions-bitrateviewer",
        "cmd_dpkg": "apt-get install -y enigma2-plugin-extensions-bitrateviewer",
        "restart": True,
    },
    {
        "id": "blackharmony-fhd",
        "name": "BlackHarmony FHD",
        "developer": "Chocholousek & oottppxx",
        "category": "skins",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "5.9 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openatv","openpli","openbh","egami","pure2","openspa","openvix","vti"],
        "description": "BlackHarmony FHD by Chocholousek & oottppxx — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/black-neon/black-neon.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/black-neon/black-neon.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "image-blackhole",
        "name": "BlackHole / OpenBH Vu+ (Live — All Vu+)",
        "developer": "fairbird (رائد)",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "6.0 / 3.1.0",
        "size": "Vu+ Official",
        "py": ["py3","py2"],
        "arch": ["all","arm","mips"],
        "images": "all",
        "description": "BlackHole / OpenBH Vu+ (Live — All Vu+) by fairbird (رائد) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); echo \"====================================================\"; echo \"[mizou1984] BlackHole Official Image (Vu+ Receivers)\"; echo \"Detected Box: $BOX | Arch: $(uname -m)\"; echo \"Official Vu+ BlackHole Portal: https://www.vuplus-community.net\"; echo \"OpenBlackHole Modern Py3 Portal: https://images.openbh.net\"; echo \"Tip: For direct TV flashing install Image Downloader plugin above.\"; echo \"====================================================\"",
        "cmd_dpkg": "echo \"[mizou1984] BlackHole Official Portal: https://www.vuplus-community.net (Vu+ receivers only)\"",
        "restart": False,
    },
    {
        "id": "blackspa-fhd",
        "name": "BlackSPA FHD 1080 (OpenSPA Official)",
        "developer": "OpenSPA Team (JR)",
        "category": "skins",
        "family": "",
        "family_title": "",
        "version": "1.1",
        "size": "6.5 MB",
        "py": ["py3"],
        "arch": ["arm","mips"],
        "images": ["openspa","openatv"],
        "description": "BlackSPA FHD 1080 (OpenSPA Official) by OpenSPA Team (JR) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "ARCH=$(uname -m); if echo \"$ARCH\" | grep -qiE \"mips\"; then BASE=\"https://openspa.webhop.info/feeds/8.6/vuduo2/mips32el\"; SFX=\"mips32el\"; else BASE=\"https://openspa.webhop.info/feeds/8.6/sf8008/cortexa15hf-neon-vfpv4\"; SFX=\"cortexa15hf-neon-vfpv4\"; fi; mkdir -p /tmp/bspa && for P in \"components-jrlg_1.1+git0+692385a83b-r0_${SFX}.ipk\" \"openspa-components_1.2+git0+692385a83b-r0_${SFX}.ipk\" \"enigma2-plugin-extensions-blackspapanel_1.1+git0+692385a83b-r0_${SFX}.ipk\" \"enigma2-plugin-extensions-spametrixjr_1.1+git0+692385a83b-r0_${SFX}.ipk\" \"enigma2-plugin-skins-blackspa1080_1.1+git0+692385a83b-r0_${SFX}.ipk\"; do wget -q \"--no-check-certificate\" -O \"/tmp/bspa/$P\" \"$BASE/$P\"; done && opkg install --force-overwrite --force-depends --force-architecture /tmp/bspa/*.ipk && rm -rf /tmp/bspa",
        "cmd_dpkg": "echo \"[mizou1984] BlackSPA FHD requires an opkg Enigma2 image (OpenSPA recommended).\" && exit 1",
        "restart": True,
    },
    {
        "id": "bootlogo-swapper",
        "name": "BootLogoSwapper",
        "developer": "ElieSat (إيلي سات)",
        "category": "bootlogos",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "4.2 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "BootLogoSwapper by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/bootlogoswapper/bootlogoswapper-eliesat-special-edition.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/bootlogoswapper/bootlogoswapper-eliesat-special-edition.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "bouquetmakerxtream",
        "name": "BouquetMakerXtream",
        "developer": "KiddaC",
        "category": "iptv",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "1.7 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "BouquetMakerXtream by KiddaC — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/bouquetmakerxtream/bouquetmakerxtream.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/bouquetmakerxtream/bouquetmakerxtream.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "cacheflush",
        "name": "CacheFlush",
        "developer": "fairbird (رائد)",
        "category": "system_tools",
        "family": "",
        "family_title": "",
        "version": "2.1",
        "size": "210 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "CacheFlush by fairbird (رائد) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "opkg update && opkg install enigma2-plugin-extensions-cacheflush",
        "cmd_dpkg": "apt-get update && apt-get install -y enigma2-plugin-extensions-cacheflush",
        "restart": False,
    },
    {
        "id": "cccam-232-levi45",
        "name": "CCcam 2.3.2 Classic (Levi45 Edition)",
        "developer": "Levi45",
        "category": "softcams",
        "family": "cccam",
        "family_title": "CCcam (All Versions)",
        "version": "2.3.2",
        "size": "955 KB",
        "py": ["py3","py2"],
        "arch": ["arm","mips"],
        "images": "all",
        "description": "CCcam 2.3.2 Classic (Levi45 Edition) by Levi45 — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "rm -f /tmp/cccam-levi45.ipk && (wget --no-check-certificate -q -O /tmp/cccam-levi45.ipk https://gitlab.com/eliesat/softcams/-/raw/main/levi/enigma2-plugin-softcams-cccam-levi45_232_all.ipk || curl -fsSLk -o /tmp/cccam-levi45.ipk https://gitlab.com/eliesat/softcams/-/raw/main/levi/enigma2-plugin-softcams-cccam-levi45_232_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/cccam-levi45.ipk && rm -f /tmp/cccam-levi45.ipk",
        "cmd_dpkg": "rm -f /tmp/cccam-levi45.ipk && (wget --no-check-certificate -q -O /tmp/cccam-levi45.ipk https://gitlab.com/eliesat/softcams/-/raw/main/levi/enigma2-plugin-softcams-cccam-levi45_232_all.ipk || curl -fsSLk -o /tmp/cccam-levi45.ipk https://gitlab.com/eliesat/softcams/-/raw/main/levi/enigma2-plugin-softcams-cccam-levi45_232_all.ipk) && dpkg -i --force-overwrite /tmp/cccam-levi45.ipk 2>/dev/null || true; rm -f /tmp/cccam-levi45.ipk",
        "restart": False,
    },
    {
        "id": "cccam-raed-multi",
        "name": "CCcam 2.3.9 Multi-Image Pack (RAED — OpenSPA / Merlin / GP / VTi / ATV)",
        "developer": "fairbird (رائد)",
        "category": "softcams",
        "family": "cccam",
        "family_title": "CCcam (All Versions)",
        "version": "2.3.9-all",
        "size": "2.8 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "CCcam 2.3.9 Multi-Image Pack (RAED — OpenSPA / Merlin / GP / VTi / ATV) by fairbird (رائد) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "rm -rf /tmp/cccam_all.tar.gz /tmp/cccam_ext && (wget --no-check-certificate -q -O /tmp/cccam_all.tar.gz https://raw.githubusercontent.com/emilnabil/download-plugins/main/cccam_all.tar.gz || curl -fsSLk -o /tmp/cccam_all.tar.gz https://raw.githubusercontent.com/emilnabil/download-plugins/main/cccam_all.tar.gz) && tar -xzf /tmp/cccam_all.tar.gz -C / && rm -f /tmp/cccam_all.tar.gz && echo \"[mizou1984] CCcam Multi-Image Pack installed!\"",
        "cmd_dpkg": "rm -rf /tmp/cccam_all.tar.gz /tmp/cccam_ext && (wget --no-check-certificate -q -O /tmp/cccam_all.tar.gz https://raw.githubusercontent.com/emilnabil/download-plugins/main/cccam_all.tar.gz || curl -fsSLk -o /tmp/cccam_all.tar.gz https://raw.githubusercontent.com/emilnabil/download-plugins/main/cccam_all.tar.gz) && tar -xzf /tmp/cccam_all.tar.gz -C / && rm -f /tmp/cccam_all.tar.gz && echo \"[mizou1984] CCcam Multi-Image Pack installed!\"",
        "restart": False,
    },
    {
        "id": "cccam-universal",
        "name": "CCcam 2.3.9-r6 Official (ARM / AArch64 / MIPS)",
        "developer": "MOHAMED_OS",
        "category": "softcams",
        "family": "cccam",
        "family_title": "CCcam (All Versions)",
        "version": "2.3.9-r6",
        "size": "1.1 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "CCcam 2.3.9-r6 Official (ARM / AArch64 / MIPS) by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/cccam/cccam.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/cccam/cccam.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "cccam-adder",
        "name": "CCcam Adder (Easy-CCcam)",
        "developer": "ElieSat (إيلي سات)",
        "category": "softcams",
        "family": "",
        "family_title": "",
        "version": "0.2",
        "size": "480 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "CCcam Adder (Easy-CCcam) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emil237/plugins/refs/heads/main/easy-cccam/easy-cccam.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emil237/plugins/refs/heads/main/easy-cccam/easy-cccam.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "cccam-info",
        "name": "CCcam Info",
        "developer": "ElieSat (إيلي سات)",
        "category": "softcams",
        "family": "",
        "family_title": "",
        "version": "1.9",
        "size": "510 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "CCcam Info by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/cccaminfo/cccaminfo.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/cccaminfo/cccaminfo.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ch-logo-changer",
        "name": "Ch Logo Changer",
        "developer": "ElieSat (إيلي سات)",
        "category": "picons_feeds",
        "family": "",
        "family_title": "",
        "version": "1.5.0",
        "size": "950 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Ch Logo Changer by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/chlogochanger/chlogochanger.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/chlogochanger/chlogochanger.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "channel-lingo",
        "name": "ChannelLingo (IET5 Live Whisper AI Translator)",
        "developer": "Saiedf & IET5 Team",
        "category": "epg_subtitles",
        "family": "",
        "family_title": "",
        "version": "1.15",
        "size": "4.1 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "ChannelLingo (IET5 Live Whisper AI Translator) by Saiedf & IET5 Team — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Saiedf/ChannelLingo/main/Release/UNIVERSAL/installer_ChannelLingo_auto.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Saiedf/ChannelLingo/main/Release/UNIVERSAL/installer_ChannelLingo_auto.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "channel-tint",
        "name": "ChannelTint (Channel Colorizer Pro)",
        "developer": "Hamdy Ahmed (Ham-ahmed)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "1.3.1",
        "size": "1.4 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "ChannelTint (Channel Colorizer Pro) by Hamdy Ahmed (Ham-ahmed) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ham-ahmed/3011/main/Channel_Tint.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ham-ahmed/3011/main/Channel_Tint.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "chocholousek-picons",
        "name": "Chocholousek Picons",
        "developer": "Chocholousek & oottppxx",
        "category": "picons_feeds",
        "family": "",
        "family_title": "",
        "version": "5.0.261110",
        "size": "1.3 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Chocholousek Picons by Chocholousek & oottppxx — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://github.com/s3n0/e2plugins/raw/master/ChocholousekPicons/online-setup -O - | bash -s install",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://github.com/s3n0/e2plugins/raw/master/ChocholousekPicons/online-setup -O - | bash -s install",
        "restart": True,
    },
    {
        "id": "ciefp-opensubtitles",
        "name": "Ciefp OpenSubtitles",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "epg_subtitles",
        "family": "",
        "family_title": "",
        "version": "1.5",
        "size": "890 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Ciefp OpenSubtitles by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpOpenSubtitles/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpOpenSubtitles/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ciefp-oscam-editor",
        "name": "Ciefp OSCam Editor",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "softcams",
        "family": "",
        "family_title": "",
        "version": "2.0.1",
        "size": "1.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Ciefp OSCam Editor by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpOscamEditor/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpOscamEditor/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ciefp-panel",
        "name": "Ciefp Panel (CIFP)",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "panels",
        "family": "",
        "family_title": "",
        "version": "2.9",
        "size": "1.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Ciefp Panel (CIFP) by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpPlugins/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpPlugins/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ciefp-picon-manager",
        "name": "ciefp Picon Manager",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "picons_feeds",
        "family": "",
        "family_title": "",
        "version": "2.8.0",
        "size": "1.2 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "ciefp Picon Manager by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpPiconManager/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpPiconManager/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "channels-ciefp-motor",
        "name": "Ciefp Settings — All Satellites Motor",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "channels",
        "family": "ciefp-settings",
        "family_title": "Ciefp Channel Settings (Motor & Panel)",
        "version": "Latest",
        "size": "1.5 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Ciefp Settings — All Satellites Motor by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/settings/-/raw/main/ciefp-motor/ciefp-motor.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/settings/-/raw/main/ciefp-motor/ciefp-motor.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "channels-ciefp-panel",
        "name": "Ciefp Settings Panel (Auto-Updater)",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "channels",
        "family": "ciefp-settings",
        "family_title": "Ciefp Channel Settings (Motor & Panel)",
        "version": "7.4",
        "size": "1.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Ciefp Settings Panel (Auto-Updater) by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpsettingsPanel/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpsettingsPanel/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ciefp-bootlogo",
        "name": "CiefpBootlogo (4K Bootlogo Switcher & Gallery)",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "bootlogos",
        "family": "",
        "family_title": "",
        "version": "1.0",
        "size": "3.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "CiefpBootlogo (4K Bootlogo Switcher & Gallery) by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpBootlogo/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpBootlogo/main/installer.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "ciefp-channel-history",
        "name": "CiefpChannelHistory v1.1 (Quick Recall & History)",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "channels",
        "family": "",
        "family_title": "",
        "version": "1.1",
        "size": "0.6 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "CiefpChannelHistory v1.1 (Quick Recall & History) by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpChannelHistory/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpChannelHistory/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ciefp-e2editor",
        "name": "CiefpE2editor (Bouquet & Channel Editor)",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "channels",
        "family": "",
        "family_title": "",
        "version": "2.3",
        "size": "1.3 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "CiefpE2editor (Bouquet & Channel Editor) by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpE2editor/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpE2editor/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ciefp-easy-setup",
        "name": "CiefpEasySetup v3.4 (One-Click Receiver Configurator)",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "system_tools",
        "family": "",
        "family_title": "",
        "version": "3.4",
        "size": "1.1 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "CiefpEasySetup v3.4 (One-Click Receiver Configurator) by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpEasySetup/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpEasySetup/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ciefp-kingsat",
        "name": "CiefpKingSat v2.2 (Live KingOfSat Feeds & Updates)",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "channels",
        "family": "",
        "family_title": "",
        "version": "2.2",
        "size": "1.1 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "CiefpKingSat v2.2 (Live KingOfSat Feeds & Updates) by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpKingSat/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpKingSat/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ciefp-rotten-tomatoes",
        "name": "CiefpRottenTomatoes v1.5 (Movies Ratings & Reviews)",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "1.5",
        "size": "0.9 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "CiefpRottenTomatoes v1.5 (Movies Ratings & Reviews) by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpRottenTomatoes/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpRottenTomatoes/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ciefp-satellite-analyzer",
        "name": "CiefpSatelliteAnalyzer v1.8 (Satellites & lamedb Analyzer)",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "system_tools",
        "family": "",
        "family_title": "",
        "version": "1.8",
        "size": "1.0 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "CiefpSatelliteAnalyzer v1.8 (Satellites & lamedb Analyzer) by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpSatelliteAnalyzer/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpSatelliteAnalyzer/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ciefpsettings-panel",
        "name": "CiefpsettingsPanel v7.4 (Channels & Panel)",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "panels",
        "family": "",
        "family_title": "",
        "version": "7.4",
        "size": "1.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "CiefpsettingsPanel v7.4 (Channels & Panel) by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpsettingsPanel/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpsettingsPanel/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ciefp-sfiles",
        "name": "CiefpSfiles (Stalker / Ministra IPTV Player)",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "iptv",
        "family": "",
        "family_title": "",
        "version": "2.3.2",
        "size": "1.6 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "CiefpSfiles (Stalker / Ministra IPTV Player) by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpSfiles/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpSfiles/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ciefp-signal-info",
        "name": "CiefpSignalInfo (Precision SNR/AGC/BER Meter)",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "system_tools",
        "family": "",
        "family_title": "",
        "version": "1.0",
        "size": "0.7 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "CiefpSignalInfo (Precision SNR/AGC/BER Meter) by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpSignalInfo/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpSignalInfo/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ciefp-srt-player",
        "name": "CiefpSRTplayer v1.2 (External SRT Subtitle Overlay)",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "epg_subtitles",
        "family": "",
        "family_title": "",
        "version": "1.2",
        "size": "0.8 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "CiefpSRTplayer v1.2 (External SRT Subtitle Overlay) by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpSRTplayer/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpSRTplayer/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ciefp-tmdb-search",
        "name": "CiefpTMDBSearch v3.0 (Movies, Series & Cast Lookup)",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "3.0",
        "size": "1.3 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "CiefpTMDBSearch v3.0 (Movies, Series & Cast Lookup) by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpTMDBSearch/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpTMDBSearch/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ciefp-vibes",
        "name": "CiefpVibes v2.9 (Web Radio, Music & Video Streams)",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "sports_media",
        "family": "",
        "family_title": "",
        "version": "2.9",
        "size": "1.8 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "CiefpVibes v2.9 (Web Radio, Music & Video Streams) by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpVibes/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpVibes/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ciefp-video-player",
        "name": "CiefpVideoPlayer v1.9 (Local & Network Media Player)",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "sports_media",
        "family": "",
        "family_title": "",
        "version": "1.9",
        "size": "1.2 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "CiefpVideoPlayer v1.9 (Local & Network Media Player) by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpVideoPlayer/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpVideoPlayer/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ciefp-xfiles",
        "name": "CiefpXfiles (Xtream Codes IPTV Player)",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "iptv",
        "family": "",
        "family_title": "",
        "version": "1.0.3",
        "size": "1.4 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "CiefpXfiles (Xtream Codes IPTV Player) by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpXfiles/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpXfiles/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ciefp-youtube",
        "name": "CiefpYouTube v2.4 (Clean YouTube Player & Playlists)",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "sports_media",
        "family": "",
        "family_title": "",
        "version": "2.4",
        "size": "2.0 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "CiefpYouTube v2.4 (Clean YouTube Player & Playlists) by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpYouTube/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpYouTube/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "cineview-fhd",
        "name": "CinemaView FHD (CineView MLA)",
        "developer": "Emil Nabil (Emil237)",
        "category": "skins",
        "family": "",
        "family_title": "",
        "version": "1.1.3",
        "size": "7.8 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openatv","openbh","openvix","openpli","egami"],
        "description": "CinemaView FHD (CineView MLA) by Emil Nabil (Emil237) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emilnabil/download-plugins/main/skin-cineview/CineView.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emilnabil/download-plugins/main/skin-cineview/CineView.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "bootlogo-city",
        "name": "City Night 4K Bootlogos",
        "developer": "ElieSat (إيلي سات)",
        "category": "bootlogos",
        "family": "bootlogo-4k-packs",
        "family_title": "4K Bootlogo Packs (باقات الشعارات)",
        "version": "1.0",
        "size": "3.9 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "City Night 4K Bootlogos by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/display/-/raw/main/city/bootlogos-city.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/display/-/raw/main/city/bootlogos-city.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "image-cobralibero",
        "name": "CobraLiberoSat 9.0 & Backups (Live)",
        "developer": "HD Satelit & PKTeam zukonMOD",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "9.0-Live",
        "size": "Live Mirror",
        "py": ["py3"],
        "arch": ["arm","aarch64"],
        "images": "all",
        "description": "CobraLiberoSat 9.0 & Backups (Live) by HD Satelit & PKTeam zukonMOD — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "echo \"[mizou1984] Browse CobraLiberoSat directly inside mizou1984 Store -> Images\"",
        "cmd_dpkg": "echo \"[mizou1984] Browse CobraLiberoSat directly inside mizou1984 Store -> Images\"",
        "restart": False,
    },
    {
        "id": "image-corvoboys",
        "name": "CorvoBoys 08 & Tested Backups (Live)",
        "developer": "HD Satelit & PKTeam zukonMOD",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "08-Live",
        "size": "Live Mirror",
        "py": ["py3"],
        "arch": ["arm","aarch64"],
        "images": "all",
        "description": "CorvoBoys 08 & Tested Backups (Live) by HD Satelit & PKTeam zukonMOD — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "echo \"[mizou1984] Browse CorvoBoys directly inside mizou1984 Store -> Images\"",
        "cmd_dpkg": "echo \"[mizou1984] Browse CorvoBoys directly inside mizou1984 Store -> Images\"",
        "restart": False,
    },
    {
        "id": "image-defineos",
        "name": "Define OS / Gazal / Densy Linux (Dual-OS Live)",
        "developer": "HD Satelit & PKTeam zukonMOD",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "2.01-Live",
        "size": "Live Mirror",
        "py": ["py3"],
        "arch": ["arm","aarch64"],
        "images": "all",
        "description": "Define OS / Gazal / Densy Linux (Dual-OS Live) by HD Satelit & PKTeam zukonMOD — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "echo \"[mizou1984] Browse Define OS directly inside mizou1984 Store -> Images\"",
        "cmd_dpkg": "echo \"[mizou1984] Browse Define OS directly inside mizou1984 Store -> Images\"",
        "restart": False,
    },
    {
        "id": "dish-pointer",
        "name": "Dish Pointer (CiefpDishPointer)",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "system_tools",
        "family": "",
        "family_title": "",
        "version": "1.1",
        "size": "1.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Dish Pointer (CiefpDishPointer) by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpDishPointer/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpDishPointer/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "image-dreamelite",
        "name": "Dream-Elite 7.1 / DEP (Dreambox Official Live)",
        "developer": "HD Satelit & PKTeam zukonMOD",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "7.1-DEP",
        "size": "Live Mirror",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": ["dreamos"],
        "description": "Dream-Elite 7.1 / DEP (Dreambox Official Live) by HD Satelit & PKTeam zukonMOD — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "echo \"[mizou1984] Browse Dream-Elite 7.1 directly inside mizou1984 Store -> Images\"",
        "cmd_dpkg": "echo \"[mizou1984] Browse Dream-Elite 7.1 directly inside mizou1984 Store -> Images\"",
        "restart": False,
    },
    {
        "id": "dream-explorer",
        "name": "DreamExplorer",
        "developer": "Lululla (Linuxsat)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "7.5",
        "size": "380 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "DreamExplorer by Lululla (Linuxsat) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "opkg install enigma2-plugin-extensions-dreamexplorer",
        "cmd_dpkg": "apt-get install -y enigma2-plugin-extensions-dreamexplorer",
        "restart": True,
    },
    {
        "id": "image-dreamos",
        "name": "DreamOS / GP4.2 (Dreambox Official)",
        "developer": "fairbird (رائد)",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "OE2.5 / OE2.6",
        "size": "Dreambox Official",
        "py": ["py2","py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "DreamOS / GP4.2 (Dreambox Official) by fairbird (رائد) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "BOX=$(cat /proc/stb/info/model 2>/dev/null || hostname); echo \"[mizou1984] DreamOS / GP4.2 | Box: $BOX | Portal: https://dreamboxupdate.com\"",
        "cmd_dpkg": "BOX=$(cat /proc/stb/info/model 2>/dev/null || hostname); echo \"[mizou1984] DreamOS / GP4.2 | Box: $BOX | Portal: https://dreamboxupdate.com\"",
        "restart": False,
    },
    {
        "id": "dreamosat-xline",
        "name": "DreamOSat XLine (CCcam / OSCam Line Adder)",
        "developer": "Madhouse & DreamSat",
        "category": "softcams",
        "family": "",
        "family_title": "",
        "version": "1.0",
        "size": "690 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "DreamOSat XLine (CCcam / OSCam Line Adder) by Madhouse & DreamSat — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/dreamosatxline/dreamosatxline.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/dreamosatxline/dreamosatxline.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "dreamsat-panel",
        "name": "DreamSat Panel",
        "developer": "Madhouse & DreamSat",
        "category": "panels",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "1.5 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "DreamSat Panel by Madhouse & DreamSat — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/emilpanel/emilpanel.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/emilpanel/emilpanel.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "e2-doctor",
        "name": "E2 Doctor (System Diagnostic & Auto-Repair)",
        "developer": "ElieSat (إيلي سات)",
        "category": "system_tools",
        "family": "",
        "family_title": "",
        "version": "2.0",
        "size": "1.2 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "E2 Doctor (System Diagnostic & Auto-Repair) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/OliOli2013/E2-Doctor-Plugin/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/OliOli2013/E2-Doctor-Plugin/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "e2-biss-key-editor",
        "name": "E2BissKeyEditor (BISS Key Editor)",
        "developer": "ElieSat (إيلي سات)",
        "category": "softcams",
        "family": "",
        "family_title": "",
        "version": "2.0",
        "size": "0.6 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "E2BissKeyEditor (BISS Key Editor) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/e2Bisskeyseditor/e2Bisskeyseditor.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/e2Bisskeyseditor/e2Bisskeyseditor.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "e2iplayer-angelheart",
        "name": "E2iPlayer (AngelHeart Arabic Hosts)",
        "developer": "MOHAMED_OS",
        "category": "sports_media",
        "family": "e2iplayer",
        "family_title": "E2iPlayer (All Versions)",
        "version": "Latest",
        "size": "8.7 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "E2iPlayer (AngelHeart Arabic Hosts) by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://github.com/angelheart150/My_e2iplayer_hosts/raw/main/install-e2iplayer-update-hosts.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://github.com/angelheart150/My_e2iplayer_hosts/raw/main/install-e2iplayer-update-hosts.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "e2iplayer-biko73",
        "name": "E2iPlayer (Biko-73 Edition)",
        "developer": "biko & A.J. (AJPanel)",
        "category": "sports_media",
        "family": "e2iplayer",
        "family_title": "E2iPlayer (All Versions)",
        "version": "Latest",
        "size": "8.6 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "E2iPlayer (Biko-73 Edition) by biko & A.J. (AJPanel) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/biko-73/E2IPlayer/main/installer_E2.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/biko-73/E2IPlayer/main/installer_E2.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "e2iplayer",
        "name": "E2iPlayer (ElieSat Main Edition)",
        "developer": "Dorik1972 & ZadMario",
        "category": "sports_media",
        "family": "e2iplayer",
        "family_title": "E2iPlayer (All Versions)",
        "version": "Latest",
        "size": "8.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "E2iPlayer (ElieSat Main Edition) by Dorik1972 & ZadMario — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/e2iplayer/e2iplayer-main.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/e2iplayer/e2iplayer-main.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "e2iplayer-eliesat-oem",
        "name": "E2iPlayer (ElieSat OEM Edition)",
        "developer": "ElieSat (إيلي سات)",
        "category": "sports_media",
        "family": "e2iplayer",
        "family_title": "E2iPlayer (All Versions)",
        "version": "Latest",
        "size": "8.1 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "E2iPlayer (ElieSat OEM Edition) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/e2iplayer-oem/e2iplayer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/e2iplayer-oem/e2iplayer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "e2iplayer-maxbambi",
        "name": "E2iPlayer (MaxBambi Edition)",
        "developer": "Dorik1972 & ZadMario",
        "category": "sports_media",
        "family": "e2iplayer",
        "family_title": "E2iPlayer (All Versions)",
        "version": "Latest",
        "size": "8.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "E2iPlayer (MaxBambi Edition) by Dorik1972 & ZadMario — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/maxbambi/e2iplayer/-/raw/master/install-e2iplayer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/maxbambi/e2iplayer/-/raw/master/install-e2iplayer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "e2iplayer-mohamed19os",
        "name": "E2iPlayer (MOHAMED19OS Official)",
        "developer": "MOHAMED_OS",
        "category": "sports_media",
        "family": "e2iplayer",
        "family_title": "E2iPlayer (All Versions)",
        "version": "Latest",
        "size": "8.5 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "E2iPlayer (MOHAMED19OS Official) by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/MOHAMED19OS/Install_E2I/main/online-setup.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/MOHAMED19OS/Install_E2I/main/online-setup.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "e2iplayer-oe-mirrors",
        "name": "E2iPlayer (OE-Mirrors Python 3)",
        "developer": "Dorik1972 & ZadMario",
        "category": "sports_media",
        "family": "e2iplayer",
        "family_title": "E2iPlayer (All Versions)",
        "version": "Latest-Py3",
        "size": "8.2 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "E2iPlayer (OE-Mirrors Python 3) by Dorik1972 & ZadMario — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/oe-mirrors/e2iplayer/python3/e2iplayer_install.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/oe-mirrors/e2iplayer/python3/e2iplayer_install.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "e2iplayer-zadmario",
        "name": "E2iPlayer (ZadMario Official)",
        "developer": "Dorik1972 & ZadMario",
        "category": "sports_media",
        "family": "e2iplayer",
        "family_title": "E2iPlayer (All Versions)",
        "version": "Latest",
        "size": "8.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "E2iPlayer (ZadMario Official) by Dorik1972 & ZadMario — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/zadmario/e2iplayer/-/raw/master/install-e2iplayer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/zadmario/e2iplayer/-/raw/master/install-e2iplayer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "e2iplayer-emil237",
        "name": "E2iPlayer / IPTVPlayer (Emil237)",
        "developer": "Emil Nabil (Emil237)",
        "category": "sports_media",
        "family": "e2iplayer",
        "family_title": "E2iPlayer (All Versions)",
        "version": "Latest",
        "size": "8.5 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "E2iPlayer / IPTVPlayer (Emil237) by Emil Nabil (Emil237) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emil237/iptvplayer/main/iptvinstaller.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emil237/iptvplayer/main/iptvinstaller.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "e2kodi",
        "name": "E2Kodi Media Player (j00zek eeRepo)",
        "developer": "j00zek (eeRepo / E2Kodi)",
        "category": "sports_media",
        "family": "",
        "family_title": "",
        "version": "26.12",
        "size": "4.5 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openatv","openpli","hyperion","openbh","egami"],
        "description": "E2Kodi Media Player (j00zek eeRepo) by j00zek (eeRepo / E2Kodi) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "python3 -c \"import re,urllib.request,os,subprocess; tx=urllib.request.urlopen('https://j00zek.github.io/eeRepo/Packages',timeout=15).read().decode('utf-8','ignore'); iv=open('/etc/image-version').read().lower() if os.path.exists('/etc/image-version') else ''; import sys; pv=sys.version_info; k='openpli-scarthgap' if 'openpli' in iv else ('atv8-py314' if (pv[0]==3 and pv[1]>=14) or '8.0' in iv else ('atv76-hyperionx2' if '7.6' in iv or 'hyperion' in iv else 'atv751-atv74')); m=re.search(r'Filename:\\\\s*(enigma2-plugin-extensions--j00zeks-e2kodi-'+k+r'_[^\\\\s]+\\\\.ipk)',tx); fn=m.group(1) if m else re.search(r'Filename:\\\\s*(enigma2-plugin-extensions--j00zeks-e2kodi-[^\\\\s]+\\\\.ipk)',tx).group(1); url='https://j00zek.github.io/eeRepo/'+fn; print('[mizou1984] Downloading:',url); urllib.request.urlretrieve(url,'/tmp/e2kodi.ipk'); rc=subprocess.call(['opkg','install','--force-overwrite','/tmp/e2kodi.ipk']); os.remove('/tmp/e2kodi.ipk'); sys.exit(rc)\"",
        "cmd_dpkg": "echo \"[mizou1984] E2Kodi eeRepo packages require an opkg Python 3 image (OpenATV / OpenPLi / Hyperion).\" && exit 1",
        "restart": True,
    },
    {
        "id": "e2m3u2bouquet",
        "name": "E2m3u2bouquet (Dorik Mod)",
        "developer": "Dorik1972 & ZadMario",
        "category": "iptv",
        "family": "",
        "family_title": "",
        "version": "2.0.13",
        "size": "1.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "E2m3u2bouquet (Dorik Mod) by Dorik1972 & ZadMario — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/e2m3u2bouquet/e2m3u2bouquet.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/e2m3u2bouquet/e2m3u2bouquet.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "e2-picons",
        "name": "E2Picons (E2Piconizer)",
        "developer": "KiddaC",
        "category": "picons_feeds",
        "family": "",
        "family_title": "",
        "version": "1.22",
        "size": "1.6 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "E2Picons (E2Piconizer) by KiddaC — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "rm -rf /tmp/e2piconizer.tar.gz /tmp/E2_Piconizer-master && wget -q \"--no-check-certificate\" https://github.com/kiddac/E2_Piconizer/archive/refs/heads/master.tar.gz -O /tmp/e2piconizer.tar.gz && tar -xzf /tmp/e2piconizer.tar.gz -C /tmp && cp -rf /tmp/E2_Piconizer-master/E2Piconizer/usr/* /usr/ && rm -rf /tmp/e2piconizer.tar.gz /tmp/E2_Piconizer-master",
        "cmd_dpkg": "rm -rf /tmp/e2piconizer.tar.gz /tmp/E2_Piconizer-master && wget -q \"--no-check-certificate\" https://github.com/kiddac/E2_Piconizer/archive/refs/heads/master.tar.gz -O /tmp/e2piconizer.tar.gz && tar -xzf /tmp/e2piconizer.tar.gz -C /tmp && cp -rf /tmp/E2_Piconizer-master/E2Piconizer/usr/* /usr/ && rm -rf /tmp/e2piconizer.tar.gz /tmp/E2_Piconizer-master",
        "restart": True,
    },
    {
        "id": "egamiboot",
        "name": "EGAMI Boot (MultiBoot)",
        "developer": "ElieSat (إيلي سات)",
        "category": "multiboot",
        "family": "",
        "family_title": "",
        "version": "10.6",
        "size": "1.8 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "EGAMI Boot (MultiBoot) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/egamiboot/egamiboot.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/egamiboot/egamiboot.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "image-egami",
        "name": "EGAMI Image (11.0 Live — Select Box)",
        "developer": "ElieSat (إيلي سات)",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "11.0",
        "size": "Auto-Box",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "EGAMI Image (11.0 Live — Select Box) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); DIR=/media/hdd/images; [ -d /media/hdd ] || DIR=/media/usb/images; [ -d /media/usb ] || [ -d /media/hdd ] || DIR=/tmp/images; mkdir -p $DIR; echo \"[mizou1984] EGAMI Image Fetcher | Box: $BOX | Save: $DIR\"; FILE=$(wget -qO- --no-check-certificate https://image.egami-image.com/index.php?open=$BOX | grep -oE \"egami-[0-9A-Za-z._-]+\\.zip\" | head -n 1); if [ -n \"$FILE\" ]; then echo \"[mizou1984] Downloading $FILE ...\"; wget --no-check-certificate -O \"$DIR/$FILE\" \"https://image.egami-image.com/$BOX/$FILE\" && echo \"[mizou1984] Saved to $DIR/$FILE — Flash via Image Manager / Flash Online!\"; else echo \"[mizou1984] Box $BOX: Visit https://egami-image.com or install Image Downloader plugin from this Images menu.\"; fi",
        "cmd_dpkg": "echo \"[mizou1984] EGAMI Official Portal: https://egami-image.com — Install Image Downloader plugin from this menu for online flashing.\"",
        "restart": False,
    },
    {
        "id": "eliesat-panel",
        "name": "ElieSat Panel",
        "developer": "ElieSat (إيلي سات)",
        "category": "panels",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "2.3 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "ElieSat Panel by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/eliesatpanel/-/raw/main/eliesatpanel.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/eliesatpanel/-/raw/main/eliesatpanel.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "bootlogo-eliesat",
        "name": "ElieSat Special Edition 4K Bootlogos",
        "developer": "ElieSat (إيلي سات)",
        "category": "bootlogos",
        "family": "bootlogo-4k-packs",
        "family_title": "4K Bootlogo Packs (باقات الشعارات)",
        "version": "1.0",
        "size": "4.5 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "ElieSat Special Edition 4K Bootlogos by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/display/-/raw/main/eliesat/bootlogos-eliesat-special-edition-1.0.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/display/-/raw/main/eliesat/bootlogos-eliesat-special-edition-1.0.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "emil-panel-pro",
        "name": "Emil Panel Pro",
        "developer": "Emil Nabil (Emil237)",
        "category": "panels",
        "family": "emil-panel",
        "family_title": "Emil Panel (Pro & Remove)",
        "version": "Latest",
        "size": "1.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Emil Panel Pro by Emil Nabil (Emil237) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emilnabil/download-plugins/main/EmilPanelPro/emilpanelpro.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emilnabil/download-plugins/main/EmilPanelPro/emilpanelpro.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "emil-remove-panel",
        "name": "Emil Remove Panel",
        "developer": "Emil Nabil (Emil237)",
        "category": "panels",
        "family": "emil-panel",
        "family_title": "Emil Panel (Pro & Remove)",
        "version": "Latest",
        "size": "620 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Emil Remove Panel by Emil Nabil (Emil237) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emilnabil/download-plugins/main/EmilRemovePackage/EmilRemovePackage.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emilnabil/download-plugins/main/EmilRemovePackage/EmilRemovePackage.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "enigma-prayer",
        "name": "Enigma Prayer (مواقيت الصلاة والأذان والقبلة)",
        "developer": "Ahmad Alarjan (EnigmaPlay)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "1.1.6",
        "size": "2.8 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Enigma Prayer (مواقيت الصلاة والأذان والقبلة) by Ahmad Alarjan (EnigmaPlay) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "rm -f /tmp/enigmaprayer.ipk && (wget -q --no-check-certificate -O /tmp/enigmaprayer.ipk \"https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmaprayer/v1.1.6/enigma2-plugin-extensions-enigmaprayer_1.1.6_all.ipk\" || curl -fsSLk -o /tmp/enigmaprayer.ipk \"https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmaprayer/v1.1.6/enigma2-plugin-extensions-enigmaprayer_1.1.6_all.ipk\") && opkg install --force-overwrite --force-reinstall /tmp/enigmaprayer.ipk && rm -f /tmp/enigmaprayer.ipk",
        "cmd_dpkg": "rm -f /tmp/enigmaprayer.ipk && (wget -q --no-check-certificate -O /tmp/enigmaprayer.ipk \"https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmaprayer/v1.1.6/enigma2-plugin-extensions-enigmaprayer_1.1.6_all.ipk\" || curl -fsSLk -o /tmp/enigmaprayer.ipk \"https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmaprayer/v1.1.6/enigma2-plugin-extensions-enigmaprayer_1.1.6_all.ipk\") && (dpkg -i --force-overwrite /tmp/enigmaprayer.ipk || (mkdir -p /tmp/ep_ext && cd /tmp/ep_ext && ar x /tmp/enigmaprayer.ipk && tar -xzf data.tar.* -C / 2>/dev/null || tar -xJf data.tar.* -C / 2>/dev/null)) && rm -rf /tmp/enigmaprayer.ipk /tmp/ep_ext",
        "restart": True,
    },
    {
        "id": "enigma-translate",
        "name": "Enigma Translate (Live AI & DVB Arabic Translator)",
        "developer": "Ahmad Alarjan (EnigmaPlay)",
        "category": "epg_subtitles",
        "family": "",
        "family_title": "",
        "version": "1.0.64.3",
        "size": "1.8 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Enigma Translate (Live AI & DVB Arabic Translator) by Ahmad Alarjan (EnigmaPlay) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "rm -f /tmp/enigmatranslate.ipk && (wget -q --no-check-certificate -O /tmp/enigmatranslate.ipk \"https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmatranslate/1.0.64.3/enigma2-plugin-extensions-enigmatranslate_1.0.64.3_all.ipk\" || curl -fsSLk -o /tmp/enigmatranslate.ipk \"https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmatranslate/1.0.64.3/enigma2-plugin-extensions-enigmatranslate_1.0.64.3_all.ipk\") && opkg install --force-overwrite --force-reinstall /tmp/enigmatranslate.ipk && rm -f /tmp/enigmatranslate.ipk",
        "cmd_dpkg": "rm -f /tmp/enigmatranslate.ipk && (wget -q --no-check-certificate -O /tmp/enigmatranslate.ipk \"https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmatranslate/1.0.64.3/enigma2-plugin-extensions-enigmatranslate_1.0.64.3_all.ipk\" || curl -fsSLk -o /tmp/enigmatranslate.ipk \"https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmatranslate/1.0.64.3/enigma2-plugin-extensions-enigmatranslate_1.0.64.3_all.ipk\") && (mkdir -p /tmp/et_ext && cd /tmp/et_ext && ar x /tmp/enigmatranslate.ipk && (tar -xzf data.tar.* -C / 2>/dev/null || tar -xJf data.tar.* -C / 2>/dev/null)) && rm -rf /tmp/enigmatranslate.ipk /tmp/et_ext",
        "restart": True,
    },
    {
        "id": "enigma2-reader-adder",
        "name": "Enigma2 Reader Adder (OSCam / NCam / CCcam)",
        "developer": "ElieSat (إيلي سات)",
        "category": "softcams",
        "family": "",
        "family_title": "",
        "version": "1.2",
        "size": "540 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Enigma2 Reader Adder (OSCam / NCam / CCcam) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emilnabil/download-plugins/refs/heads/main/enigma2readeradder/enigma2readeradder.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emilnabil/download-plugins/refs/heads/main/enigma2readeradder/enigma2readeradder.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "enigma-play",
        "name": "EnigmaPlay",
        "developer": "Ahmad Alarjan (EnigmaPlay)",
        "category": "panels",
        "family": "",
        "family_title": "",
        "version": "2.6.0",
        "size": "2.0 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "EnigmaPlay by Ahmad Alarjan (EnigmaPlay) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/install.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/install.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "enigma-tube",
        "name": "EnigmaTube (e2tube v2.30.0 Free 4K YouTube)",
        "developer": "Ahmad Alarjan (EnigmaPlay)",
        "category": "sports_media",
        "family": "",
        "family_title": "",
        "version": "2.30.0",
        "size": "3.9 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "EnigmaTube (e2tube v2.30.0 Free 4K YouTube) by Ahmad Alarjan (EnigmaPlay) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "PY=$(python3 -c 'import sys; print(\"%d.%d\" % (sys.version_info[0], sys.version_info[1]))' 2>/dev/null || echo \"3.12\"); case \"$(uname -m)\" in aarch64|arm64) ARCH=\"aarch64\";; mips*) ARCH=\"mipsel\";; *) ARCH=\"arm\";; esac; URL=\"https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/e2tube/v2.30.0/python${PY}/${ARCH}/enigma2-plugin-extensions-e2tube_2.30.0_${ARCH}_py${PY}.ipk\"; echo \"[EnigmaTube] Detected Python $PY | Arch $ARCH\"; rm -f /tmp/e2tube.ipk && (wget -q --no-check-certificate -O /tmp/e2tube.ipk \"$URL\" || curl -fsSLk -o /tmp/e2tube.ipk \"$URL\") && opkg install --force-overwrite --force-reinstall /tmp/e2tube.ipk && rm -f /tmp/e2tube.ipk",
        "cmd_dpkg": "PY=$(python3 -c 'import sys; print(\"%d.%d\" % (sys.version_info[0], sys.version_info[1]))' 2>/dev/null || echo \"3.12\"); case \"$(uname -m)\" in aarch64|arm64) ARCH=\"aarch64\";; mips*) ARCH=\"mipsel\";; *) ARCH=\"arm\";; esac; URL=\"https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/e2tube/v2.30.0/python${PY}/${ARCH}/enigma2-plugin-extensions-e2tube_2.30.0_${ARCH}_py${PY}.ipk\"; echo \"[EnigmaTube] Detected Python $PY | Arch $ARCH\"; rm -f /tmp/e2tube.ipk && (wget -q --no-check-certificate -O /tmp/e2tube.ipk \"$URL\" || curl -fsSLk -o /tmp/e2tube.ipk \"$URL\") && mkdir -p /tmp/e2t_ext && cd /tmp/e2t_ext && ar x /tmp/e2tube.ipk && (tar -xzf data.tar.* -C / 2>/dev/null || tar -xJf data.tar.* -C / 2>/dev/null) && rm -rf /tmp/e2tube.ipk /tmp/e2t_ext",
        "restart": True,
    },
    {
        "id": "epg-grabber-ziko",
        "name": "EPG Grabber",
        "developer": "ziko",
        "category": "epg_subtitles",
        "family": "",
        "family_title": "",
        "version": "25.7",
        "size": "1.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "EPG Grabber by ziko — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ziko-ZR1/Epg-plugin/master/Download/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ziko-ZR1/Epg-plugin/master/Download/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "epgimport-dorik",
        "name": "EPGImport (Dorik1972 Mod)",
        "developer": "Dorik1972 & ZadMario",
        "category": "epg_subtitles",
        "family": "",
        "family_title": "",
        "version": "1.9.1",
        "size": "740 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "EPGImport (Dorik1972 Mod) by Dorik1972 & ZadMario — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/epgimport-mod-dorik1972/epgimport-mod-dorik1972.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/epgimport-mod-dorik1972/epgimport-mod-dorik1972.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "epg-translator",
        "name": "EPGTranslator",
        "developer": "ElieSat (إيلي سات)",
        "category": "epg_subtitles",
        "family": "",
        "family_title": "",
        "version": "1.6",
        "size": "540 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "EPGTranslator by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "opkg install enigma2-plugin-extensions-epgtranslator || opkg install enigma2-plugin-extensions-translator",
        "cmd_dpkg": "apt-get install -y enigma2-plugin-extensions-epgtranslator",
        "restart": True,
    },
    {
        "id": "es-iptv-player",
        "name": "ES IPTV Player (EStalker / ElieSat IPTV)",
        "developer": "ElieSat (إيلي سات)",
        "category": "iptv",
        "family": "",
        "family_title": "",
        "version": "1.8",
        "size": "2.9 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "ES IPTV Player (EStalker / ElieSat IPTV) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/estalker/estalker.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/estalker/estalker.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "es-iptvplayer-e2i",
        "name": "ES-IPTVPlayer (ElieSat E2iPlayer Edition)",
        "developer": "ElieSat (إيلي سات)",
        "category": "iptv",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "6.8 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "ES-IPTVPlayer (ElieSat E2iPlayer Edition) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/e2iplayer/e2iplayer-main.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/e2iplayer/e2iplayer-main.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "es-translator",
        "name": "ES-Translator (ElieSat AiTranslateS)",
        "developer": "ElieSat (إيلي سات)",
        "category": "epg_subtitles",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "1.7 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "ES-Translator (ElieSat AiTranslateS) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/aitranslate/aitranslate.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/aitranslate/aitranslate.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "eschcolor",
        "name": "ESChColor (Channel Coloring Plugin)",
        "developer": "Yassin7 & Fury (ServerColoring)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "2.4",
        "size": "0.9 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "ESChColor (Channel Coloring Plugin) by Yassin7 & Fury (ServerColoring) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/islam-2412/ServerColoring/main/fury/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/islam-2412/ServerColoring/main/fury/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "bootlogo-euro-sports",
        "name": "Euro & Football Sports Bootlogos",
        "developer": "ElieSat (إيلي سات)",
        "category": "bootlogos",
        "family": "bootlogo-4k-packs",
        "family_title": "4K Bootlogo Packs (باقات الشعارات)",
        "version": "1.0",
        "size": "3.8 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Euro & Football Sports Bootlogos by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/display/-/raw/main/euro2024/bootlogos-euro2024.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/display/-/raw/main/euro2024/bootlogos-euro2024.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "footonsat",
        "name": "FootOnsat",
        "developer": "ziko",
        "category": "sports_media",
        "family": "",
        "family_title": "",
        "version": "2.2",
        "size": "2.3 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "FootOnsat by ziko — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ziko-ZR1/FootOnsat/main/Download/install.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ziko-ZR1/FootOnsat/main/Download/install.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "foreca-weather",
        "name": "Foreca Weather",
        "developer": "Lululla (Linuxsat)",
        "category": "plugins_hub",
        "family": "weather",
        "family_title": "Weather Plugins (جميع إضافات الطقس)",
        "version": "1.2.4",
        "size": "1.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Foreca Weather by Lululla (Linuxsat) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/foreca/foreca.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/foreca/foreca.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "freeserver-mino60",
        "name": "FreeServer (Mino60 Free CCcam / OSCam)",
        "developer": "ElieSat (إيلي سات)",
        "category": "softcams",
        "family": "freeserver",
        "family_title": "FreeServer (All Versions)",
        "version": "8.3.8-r1",
        "size": "1.8 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "FreeServer (Mino60 Free CCcam / OSCam) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/freeserver/freeserver.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/freeserver/freeserver.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "fullhdline",
        "name": "FullHDLine Skin",
        "developer": "Lululla (Linuxsat)",
        "category": "skins",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "3.5 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "FullHDLine Skin by Lululla (Linuxsat) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/fullhdglass17/fullhdglass17.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/fullhdglass17/fullhdglass17.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "fury-setup-plugin",
        "name": "Fury-FHD Setup & Control",
        "developer": "Islam Salama (Fury Team)",
        "category": "skins",
        "family": "fury-fhd",
        "family_title": "Fury-FHD (Skin + Setup)",
        "version": "9.0",
        "size": "1.8 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Fury-FHD Setup & Control by Islam Salama (Fury Team) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "fury-fhd-skin",
        "name": "Fury-FHD Skin (Official)",
        "developer": "Islam Salama (Fury Team)",
        "category": "skins",
        "family": "fury-fhd",
        "family_title": "Fury-FHD (Skin + Setup)",
        "version": "9.0",
        "size": "9.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openatv","openpli","openbh","egami","pure2","openspa","openvix"],
        "description": "Fury-FHD Skin (Official) by Islam Salama (Fury Team) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "fury-biss",
        "name": "FuryBiss (Auto Feed BISS)",
        "developer": "Islam Salama (Fury Team)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "3.2",
        "size": "1.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "FuryBiss (Auto Feed BISS) by Islam Salama (Fury Team) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/islam-2412/FuryBiss/refs/heads/main/fury/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/islam-2412/FuryBiss/refs/heads/main/fury/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "fury-posterx",
        "name": "FuryPosterX",
        "developer": "Islam Salama (Fury Team)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "3.1",
        "size": "950 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "FuryPosterX by Islam Salama (Fury Team) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "channels-gioppygio",
        "name": "GioppyGio Settings & Satellites.xml",
        "developer": "Morpheus883 & Vhannibal",
        "category": "channels",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "900 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "GioppyGio Settings & Satellites.xml by Morpheus883 & Vhannibal — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/settings/-/raw/main/gioppygio/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/settings/-/raw/main/gioppygio/installer.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "glamour-aura-fhd",
        "name": "Glamour Aura FHD",
        "developer": "Lululla (Linuxsat)",
        "category": "skins",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "6.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Glamour Aura FHD by Lululla (Linuxsat) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/xdreamy/xdreamy.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/xdreamy/xdreamy.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "global-translate-pro",
        "name": "GlobalTranslatePro v5.2 (AI & Multi-Engine Translator)",
        "developer": "Hamdy Ahmed (Ham-ahmed)",
        "category": "epg_subtitles",
        "family": "",
        "family_title": "",
        "version": "5.2",
        "size": "2.1 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "GlobalTranslatePro v5.2 (AI & Multi-Engine Translator) by Hamdy Ahmed (Ham-ahmed) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ham-ahmed/Globalp/main/GlobalTranslatePro.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ham-ahmed/Globalp/main/GlobalTranslatePro.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "gosat-gcam",
        "name": "Gosat / GCam Universal (القوسات)",
        "developer": "MOHAMED_OS",
        "category": "softcams",
        "family": "",
        "family_title": "",
        "version": "2.0-11950",
        "size": "1.8 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "Gosat / GCam Universal (القوسات) by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/gosatplus.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/gosatplus.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "hasbahca-iptv",
        "name": "HasBahCa IPTV (Live Channels & VOD Updater)",
        "developer": "ElieSat (إيلي سات)",
        "category": "iptv",
        "family": "",
        "family_title": "",
        "version": "1.6",
        "size": "1.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "HasBahCa IPTV (Live Channels & VOD Updater) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/hasbahca/hasbahca.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/hasbahca/hasbahca.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "hbbtv-enigma2",
        "name": "HbbTV Browser & Interactive TV (WebKit / OpenHbbTV)",
        "developer": "ElieSat (إيلي سات)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "14.5 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "HbbTV Browser & Interactive TV (WebKit / OpenHbbTV) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "opkg update && (opkg install enigma2-plugin-extensions-hbbtv-webkit || opkg install enigma2-plugin-extensions-hbbtv || opkg install enigma2-plugin-extensions-openhbbtvbrowser)",
        "cmd_dpkg": "apt-get update && apt-get install -y enigma2-plugin-extensions-hbbtv",
        "restart": True,
    },
    {
        "id": "hd-glass-17",
        "name": "HD Glass 17 (FullHDGlass17)",
        "developer": "ElieSat (إيلي سات)",
        "category": "skins",
        "family": "",
        "family_title": "",
        "version": "9.50",
        "size": "14.5 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "HD Glass 17 (FullHDGlass17) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/fullhdglass17/fullhdglass17.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/fullhdglass17/fullhdglass17.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "image-hdsatelit",
        "name": "HDSatelit Image (0.7.8 Live — All Boxes)",
        "developer": "HD Satelit & PKTeam zukonMOD",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "0.7.8",
        "size": "Live Mirror",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "HDSatelit Image (0.7.8 Live — All Boxes) by HD Satelit & PKTeam zukonMOD — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "echo \"[mizou1984] Open HDSatelit inside mizou1984 TV Store to browse all boxes & download latest .zip from https://stb.hdsatelit.com/en/receptoare/\"",
        "cmd_dpkg": "echo \"[mizou1984] HDSatelit Official Portal: https://stb.hdsatelit.com/en/receptoare/\"",
        "restart": False,
    },
    {
        "id": "historyzap-selector",
        "name": "HistoryZap Selector",
        "developer": "Lululla (Linuxsat)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "1.9",
        "size": "410 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "HistoryZap Selector by Lululla (Linuxsat) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "opkg install enigma2-plugin-extensions-historyzapselector",
        "cmd_dpkg": "apt-get install -y enigma2-plugin-extensions-historyzapselector",
        "restart": True,
    },
    {
        "id": "image-hyperion",
        "name": "Hyperion zukonMOD (PKTeam X.2 Live — All Boxes)",
        "developer": "HD Satelit & PKTeam zukonMOD",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "X.2",
        "size": "Live Mirror",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Hyperion zukonMOD (PKTeam X.2 Live — All Boxes) by HD Satelit & PKTeam zukonMOD — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "echo \"[mizou1984] Open Hyperion zukonMOD inside mizou1984 TV Store to browse all boxes & download latest .zip from https://zukon.pl/app.php/downloadsystem\"",
        "cmd_dpkg": "echo \"[mizou1984] Hyperion zukonMOD Portal: https://zukon.pl/app.php/downloadsystem\"",
        "restart": False,
    },
    {
        "id": "image-downloader-plugin",
        "name": "Image Downloader (Flash Online)",
        "developer": "ElieSat (إيلي سات)",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "3.0",
        "size": "1.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Image Downloader (Flash Online) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/image-downloader/image-downloader.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/image-downloader/image-downloader.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "internet-speedtest",
        "name": "Internet SpeedTest",
        "developer": "ElieSat (إيلي سات)",
        "category": "system_tools",
        "family": "",
        "family_title": "",
        "version": "1.7",
        "size": "560 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Internet SpeedTest by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/internetspeedtest/internet-speed-test.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/internetspeedtest/internet-speed-test.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ipaudio-plus",
        "name": "IPAudio Pro (ElieSat Multi-Arch)",
        "developer": "ziko",
        "category": "plugins_hub",
        "family": "ipaudiopro",
        "family_title": "IPAudio Pro (All Versions)",
        "version": "Latest",
        "size": "1.3 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "IPAudio Pro (ElieSat Multi-Arch) by ziko — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/ipaudiopro/ipaudiopro.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/ipaudiopro/ipaudiopro.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ipaudiopro-zkhadiri",
        "name": "IPAudio Pro Official (zKhadiri Releases)",
        "developer": "ziko",
        "category": "plugins_hub",
        "family": "ipaudiopro",
        "family_title": "IPAudio Pro (All Versions)",
        "version": "Latest",
        "size": "1.6 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "IPAudio Pro Official (zKhadiri Releases) by ziko — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/zKhadiri/IPAudioPro-Releases-/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/zKhadiri/IPAudioPro-Releases-/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ipaudiopro-meggi",
        "name": "IPAudio Pro Universal (Meggi444)",
        "developer": "ziko",
        "category": "plugins_hub",
        "family": "ipaudiopro",
        "family_title": "IPAudio Pro (All Versions)",
        "version": "Latest",
        "size": "1.5 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "IPAudio Pro Universal (Meggi444) by ziko — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/meggi444/IPAudioPro-Releases-/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/meggi444/IPAudioPro-Releases-/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ipaudiopro-tarek",
        "name": "IPAudio Pro v2.0 (Tarek Edition)",
        "developer": "Tarek Hanfy (Mohamed Store)",
        "category": "plugins_hub",
        "family": "ipaudiopro",
        "family_title": "IPAudio Pro (All Versions)",
        "version": "2.0",
        "size": "1.4 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "IPAudio Pro v2.0 (Tarek Edition) by Tarek Hanfy (Mohamed Store) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/tarek1902/IPAudioPro/main/IPAudioPro-v2.0.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/tarek1902/IPAudioPro/main/IPAudioPro-v2.0.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "iptosat",
        "name": "IPtoSAT",
        "developer": "ziko",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "1.9",
        "size": "420 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "IPtoSAT by ziko — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q --no-check-certificate -O /tmp/iptosat.tar.gz https://github.com/zKhadiri/IPtoSAT/archive/refs/heads/main.tar.gz && tar -xzf /tmp/iptosat.tar.gz -C /tmp && mkdir -p /usr/lib/enigma2/python/Plugins/Extensions/IPtoSAT && cp -rf /tmp/IPtoSAT-main/src/IPtoSAT/* /usr/lib/enigma2/python/Plugins/Extensions/IPtoSAT/ && [ -f /etc/enigma2/iptosat.json ] || cp -f /tmp/IPtoSAT-main/src/etc/enigma2/iptosat.json /etc/enigma2/iptosat.json 2>/dev/null; rm -rf /tmp/iptosat.tar.gz /tmp/IPtoSAT-main && echo \"[mizou1984] IPtoSAT installed! Restart Enigma2 GUI.\"",
        "cmd_dpkg": "wget -q --no-check-certificate -O /tmp/iptosat.tar.gz https://github.com/zKhadiri/IPtoSAT/archive/refs/heads/main.tar.gz && tar -xzf /tmp/iptosat.tar.gz -C /tmp && mkdir -p /usr/lib/enigma2/python/Plugins/Extensions/IPtoSAT && cp -rf /tmp/IPtoSAT-main/src/IPtoSAT/* /usr/lib/enigma2/python/Plugins/Extensions/IPtoSAT/ && [ -f /etc/enigma2/iptosat.json ] || cp -f /tmp/IPtoSAT-main/src/etc/enigma2/iptosat.json /etc/enigma2/iptosat.json 2>/dev/null; rm -rf /tmp/iptosat.tar.gz /tmp/IPtoSAT-main && echo \"[mizou1984] IPtoSAT installed! Restart Enigma2 GUI.\"",
        "restart": True,
    },
    {
        "id": "jedimakerxtream",
        "name": "JediMakerXtream",
        "developer": "KiddaC",
        "category": "iptv",
        "family": "",
        "family_title": "",
        "version": "6.40.20250212",
        "size": "1.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "JediMakerXtream by KiddaC — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/jedimakerxtream/jedimakerxtream.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/jedimakerxtream/jedimakerxtream.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "keyadder",
        "name": "KeyAdder",
        "developer": "fairbird (رائد)",
        "category": "softcams",
        "family": "",
        "family_title": "",
        "version": "9.6",
        "size": "640 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "KeyAdder by fairbird (رائد) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/fairbird/KeyAdder/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/fairbird/KeyAdder/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "bootlogo-kids",
        "name": "Kids & Animation Bootlogos (Stony272)",
        "developer": "ElieSat (إيلي سات)",
        "category": "bootlogos",
        "family": "bootlogo-4k-packs",
        "family_title": "4K Bootlogo Packs (باقات الشعارات)",
        "version": "1.0",
        "size": "4.2 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Kids & Animation Bootlogos (Stony272) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/bootlogokids/bootlogokids-stony272.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/bootlogokids/bootlogokids-stony272.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "kraven-fhd",
        "name": "KravenFHD Skin (1080p)",
        "developer": "Lululla (Linuxsat)",
        "category": "skins",
        "family": "kraven-skin",
        "family_title": "Kraven Skin (HD & FHD)",
        "version": "7.0.3",
        "size": "8.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "KravenFHD Skin (1080p) by Lululla (Linuxsat) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "rm -rf /tmp/kravenfhd.tar.gz /tmp/kravenfhd_extract && mkdir -p /tmp/kravenfhd_extract && (wget --no-check-certificate -q -O /tmp/kravenfhd.tar.gz https://codeload.github.com/KravenHD/KravenFHD/tar.gz/refs/heads/master || curl -fsSLk -o /tmp/kravenfhd.tar.gz https://codeload.github.com/KravenHD/KravenFHD/tar.gz/refs/heads/master) && tar -xzf /tmp/kravenfhd.tar.gz -C /tmp/kravenfhd_extract && cp -rf /tmp/kravenfhd_extract/KravenFHD-master/usr / && ([ -d /tmp/kravenfhd_extract/KravenFHD-master/etc ] && cp -rf /tmp/kravenfhd_extract/KravenFHD-master/etc / || true) && rm -rf /tmp/kravenfhd.tar.gz /tmp/kravenfhd_extract && echo \"[mizou1984] KravenFHD installed! Open KravenFHD plugin & press GREEN to activate.\"",
        "cmd_dpkg": "rm -rf /tmp/kravenfhd.tar.gz /tmp/kravenfhd_extract && mkdir -p /tmp/kravenfhd_extract && (wget --no-check-certificate -q -O /tmp/kravenfhd.tar.gz https://codeload.github.com/KravenHD/KravenFHD/tar.gz/refs/heads/master || curl -fsSLk -o /tmp/kravenfhd.tar.gz https://codeload.github.com/KravenHD/KravenFHD/tar.gz/refs/heads/master) && tar -xzf /tmp/kravenfhd.tar.gz -C /tmp/kravenfhd_extract && cp -rf /tmp/kravenfhd_extract/KravenFHD-master/usr / && ([ -d /tmp/kravenfhd_extract/KravenFHD-master/etc ] && cp -rf /tmp/kravenfhd_extract/KravenFHD-master/etc / || true) && rm -rf /tmp/kravenfhd.tar.gz /tmp/kravenfhd_extract && echo \"[mizou1984] KravenFHD installed! Open KravenFHD plugin & press GREEN to activate.\"",
        "restart": True,
    },
    {
        "id": "kraven-hd",
        "name": "KravenHD Skin",
        "developer": "Lululla (Linuxsat)",
        "category": "skins",
        "family": "kraven-skin",
        "family_title": "Kraven Skin (HD & FHD)",
        "version": "7.6.0",
        "size": "7.8 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "KravenHD Skin by Lululla (Linuxsat) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "rm -rf /tmp/kravenhd.tar.gz /tmp/kravenhd_extract && mkdir -p /tmp/kravenhd_extract && (wget --no-check-certificate -q -O /tmp/kravenhd.tar.gz https://codeload.github.com/KravenHD/KravenHD/tar.gz/refs/heads/master || curl -fsSLk -o /tmp/kravenhd.tar.gz https://codeload.github.com/KravenHD/KravenHD/tar.gz/refs/heads/master) && tar -xzf /tmp/kravenhd.tar.gz -C /tmp/kravenhd_extract && cp -rf /tmp/kravenhd_extract/KravenHD-master/usr / && ([ -d /tmp/kravenhd_extract/KravenHD-master/etc ] && cp -rf /tmp/kravenhd_extract/KravenHD-master/etc / || true) && rm -rf /tmp/kravenhd.tar.gz /tmp/kravenhd_extract && echo \"[mizou1984] KravenHD installed! Open KravenHD plugin & press GREEN to activate.\"",
        "cmd_dpkg": "rm -rf /tmp/kravenhd.tar.gz /tmp/kravenhd_extract && mkdir -p /tmp/kravenhd_extract && (wget --no-check-certificate -q -O /tmp/kravenhd.tar.gz https://codeload.github.com/KravenHD/KravenHD/tar.gz/refs/heads/master || curl -fsSLk -o /tmp/kravenhd.tar.gz https://codeload.github.com/KravenHD/KravenHD/tar.gz/refs/heads/master) && tar -xzf /tmp/kravenhd.tar.gz -C /tmp/kravenhd_extract && cp -rf /tmp/kravenhd_extract/KravenHD-master/usr / && ([ -d /tmp/kravenhd_extract/KravenHD-master/etc ] && cp -rf /tmp/kravenhd_extract/KravenHD-master/etc / || true) && rm -rf /tmp/kravenhd.tar.gz /tmp/kravenhd_extract && echo \"[mizou1984] KravenHD installed! Open KravenHD plugin & press GREEN to activate.\"",
        "restart": True,
    },
    {
        "id": "lcd4linux",
        "name": "Lcd4linux (Color Front-Panel LCD/OLED Controller)",
        "developer": "MOHAMED_OS",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "5.1-r9",
        "size": "2.9 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Lcd4linux (Color Front-Panel LCD/OLED Controller) by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "opkg update && (for _d in python3-dateutil python3-pillow python3-six python3-simplejson python-dateutil; do opkg install \"$_d\" >/dev/null 2>&1 || true; done) && (opkg install enigma2-plugin-extensions-lcd4linux || (rm -f /tmp/lcd4linux.ipk && (wget --no-check-certificate -q -O /tmp/lcd4linux.ipk https://raw.githubusercontent.com/oe-mirrors/enigma2-plugin-extensions-lcd4linux/master/lcd4linux.ipk || true) && [ -s /tmp/lcd4linux.ipk ] && opkg install --force-overwrite /tmp/lcd4linux.ipk; rm -f /tmp/lcd4linux.ipk)) && echo \"[mizou1984] Lcd4linux + python3-dateutil ready! Configure via Menu -> Plugins -> Lcd4linux or mizou1984 LCD Studio.\"",
        "cmd_dpkg": "apt-get update && (for _d in python3-dateutil python3-pillow python3-six python3-simplejson; do apt-get install -y \"$_d\" >/dev/null 2>&1 || true; done) && apt-get install -y enigma2-plugin-extensions-lcd4linux && echo \"[mizou1984] Lcd4linux + dependencies installed on DreamOS!\"",
        "restart": True,
    },
    {
        "id": "levi45-panel",
        "name": "Levi45 Addons Panel",
        "developer": "Levi45",
        "category": "panels",
        "family": "",
        "family_title": "",
        "version": "10.4",
        "size": "1.2 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Levi45 Addons Panel by Levi45 — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/levi-45/Addon/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/levi-45/Addon/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "levi45-freeserver",
        "name": "Levi45 FreeServer",
        "developer": "Levi45",
        "category": "softcams",
        "family": "freeserver",
        "family_title": "FreeServer (All Versions)",
        "version": "2.4",
        "size": "920 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Levi45 FreeServer by Levi45 — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/levi45-freeserver/levi45-freeserver.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/levi45-freeserver/levi45-freeserver.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "levi45-multicam",
        "name": "Levi45 Multicam Manager",
        "developer": "Levi45",
        "category": "softcams",
        "family": "",
        "family_title": "",
        "version": "11950-r803",
        "size": "980 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Levi45 Multicam Manager by Levi45 — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "linuxsat-panel",
        "name": "Linuxsat-Panel",
        "developer": "Lululla (Linuxsat)",
        "category": "panels",
        "family": "",
        "family_title": "",
        "version": "3.0.9",
        "size": "2.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Linuxsat-Panel by Lululla (Linuxsat) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/linuxsat-panel/linuxsat-panel.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/linuxsat-panel/linuxsat-panel.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "live-score",
        "name": "Live Score (LiveMatch Football Results)",
        "developer": "ElieSat (إيلي سات)",
        "category": "sports_media",
        "family": "",
        "family_title": "",
        "version": "2.3",
        "size": "1.9 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Live Score (LiveMatch Football Results) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emilnabil/download-plugins/main/livematch/livematch.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emilnabil/download-plugins/main/livematch/livematch.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "live-channel-posters",
        "name": "LiveChannelPosters (Real-Time Program Posters)",
        "developer": "Hamdy Ahmed (Ham-ahmed)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "1.0",
        "size": "1.1 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "LiveChannelPosters (Real-Time Program Posters) by Hamdy Ahmed (Ham-ahmed) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ham-ahmed/LCP/main/LiveChannelPosters.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ham-ahmed/LCP/main/LiveChannelPosters.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "luka-fhd-skin",
        "name": "Luka-FHD Skin (OpenATV / EGAMI / PurE2 / OpenSPA)",
        "developer": "Madhouse & DreamSat",
        "category": "skins",
        "family": "luka-fhd",
        "family_title": "Luka-FHD Skin (All Images)",
        "version": "3.2",
        "size": "6.8 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openatv","egami","pure2","openspa","openvix","openhdf","opendroid"],
        "description": "Luka-FHD Skin (OpenATV / EGAMI / PurE2 / OpenSPA) by Madhouse & DreamSat — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/popking159/skins/refs/heads/main/lukaatv/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/popking159/skins/refs/heads/main/lukaatv/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "luka-fhd-pli-skin",
        "name": "Luka-FHD Skin (OpenPLi / OpenBH Edition)",
        "developer": "Madhouse & DreamSat",
        "category": "skins",
        "family": "luka-fhd",
        "family_title": "Luka-FHD Skin (All Images)",
        "version": "3.2-PLi",
        "size": "6.6 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openpli","openbh"],
        "description": "Luka-FHD Skin (OpenPLi / OpenBH Edition) by Madhouse & DreamSat — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/popking159/skins/refs/heads/main/lukapli/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/popking159/skins/refs/heads/main/lukapli/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "magic-panel-max",
        "name": "MagicPanelMax (Hamdy Ahmed v15.2)",
        "developer": "Hamdy Ahmed (Ham-ahmed)",
        "category": "panels",
        "family": "",
        "family_title": "",
        "version": "15.2",
        "size": "3.2 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "MagicPanelMax (Hamdy Ahmed v15.2) by Hamdy Ahmed (Ham-ahmed) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ham-ahmed/M15/refs/heads/main/MagicPanelMax-install.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ham-ahmed/M15/refs/heads/main/MagicPanelMax-install.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "mawaqit",
        "name": "Mawaqit (بلوجن مواقيت)",
        "developer": "ElieSat (إيلي سات)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "2.1.0",
        "size": "2.3 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Mawaqit (بلوجن مواقيت) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/mawaqit/mawaqit.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/mawaqit/mawaqit.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "maxy-pro-fhd-skin",
        "name": "Maxy Pro FHD Skin (OpenATV / EGAMI / PurE2)",
        "developer": "Madhouse & DreamSat",
        "category": "skins",
        "family": "maxy-pro-fhd",
        "family_title": "Maxy Pro FHD Skin (All Images)",
        "version": "3.5",
        "size": "7.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openatv","egami","pure2","openspa","openvix","openhdf","opendroid"],
        "description": "Maxy Pro FHD Skin (OpenATV / EGAMI / PurE2) by Madhouse & DreamSat — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/popking159/skins/refs/heads/main/maxyatv/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/popking159/skins/refs/heads/main/maxyatv/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "maxy-pro-fhd-pli-skin",
        "name": "Maxy Pro FHD Skin (OpenPLi / OpenBH Edition)",
        "developer": "Madhouse & DreamSat",
        "category": "skins",
        "family": "maxy-pro-fhd",
        "family_title": "Maxy Pro FHD Skin (All Images)",
        "version": "3.5-PLi",
        "size": "7.2 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openpli","openbh"],
        "description": "Maxy Pro FHD Skin (OpenPLi / OpenBH Edition) by Madhouse & DreamSat — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/maxy-fhd/maxy-fhd-pli.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/maxy-fhd/maxy-fhd-pli.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "mizou-screenshot",
        "name": "MizouScreenShot (Enigma2)",
        "developer": "mizouh / mizou1984 (قارئ القرآن و MizouScreenShot)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "1.0.3",
        "size": "240 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "MizouScreenShot (Enigma2) by mizouh / mizou1984 (قارئ القرآن و MizouScreenShot) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/mizouh1984/MizouScreenShot-Enigma2/main/install.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/mizouh1984/MizouScreenShot-Enigma2/main/install.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "mohamed-store",
        "name": "Mohamed Store (Tarek-panel)",
        "developer": "Tarek Hanfy (Mohamed Store)",
        "category": "panels",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "3.2 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Mohamed Store (Tarek-panel) by Tarek Hanfy (Mohamed Store) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/tarek1902/MohamedStore/main/install.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/tarek1902/MohamedStore/main/install.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "channels-mohamed-os",
        "name": "MOHAMED_OS Settings (Nilesat + Motor)",
        "developer": "MOHAMED_OS",
        "category": "channels",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "1.2 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "MOHAMED_OS Settings (Nilesat + Motor) by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/settings/-/raw/main/mohamed-os/mohamed-os-motor.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/settings/-/raw/main/mohamed-os/mohamed-os-motor.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "mohamed-os-feed",
        "name": "MOHAMED_OS Universal Feed",
        "developer": "MOHAMED_OS",
        "category": "picons_feeds",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "120 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "MOHAMED_OS Universal Feed by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/scripts/-/raw/main/feed/eliesat-feed.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/scripts/-/raw/main/feed/eliesat-feed.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "mohammed-skin",
        "name": "MohammedSkin FHD",
        "developer": "mido00020 (MohammedSkin)",
        "category": "skins",
        "family": "",
        "family_title": "",
        "version": "2.1.136",
        "size": "6.8 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "MohammedSkin FHD by mido00020 (MohammedSkin) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/mido00020/MohammedSkin/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/mido00020/MohammedSkin/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "bootlogo-moon",
        "name": "Moon & Space 4K Bootlogos",
        "developer": "ElieSat (إيلي سات)",
        "category": "bootlogos",
        "family": "bootlogo-4k-packs",
        "family_title": "4K Bootlogo Packs (باقات الشعارات)",
        "version": "1.0",
        "size": "3.6 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Moon & Space 4K Bootlogos by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/display/-/raw/main/moon/bootlogos-moon.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/display/-/raw/main/moon/bootlogos-moon.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "channels-morph883",
        "name": "Morpheus883 Settings (Pro Motor)",
        "developer": "Morpheus883 & Vhannibal",
        "category": "channels",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "1.3 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Morpheus883 Settings (Pro Motor) by Morpheus883 & Vhannibal — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/settings/-/raw/main/morpheus883/morpheus883-motor.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/settings/-/raw/main/morpheus883/morpheus883-motor.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "mount-manager",
        "name": "Mount Manager (HDD / USB / SD Mount Tool)",
        "developer": "ElieSat (إيلي سات)",
        "category": "system_tools",
        "family": "",
        "family_title": "",
        "version": "3.12",
        "size": "0.8 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Mount Manager (HDD / USB / SD Mount Tool) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/systemplugins/-/raw/main/mountmanager/mountmanager.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/systemplugins/-/raw/main/mountmanager/mountmanager.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "weather-msn",
        "name": "MSN Weather",
        "developer": "ElieSat (إيلي سات)",
        "category": "plugins_hub",
        "family": "weather",
        "family_title": "Weather Plugins (جميع إضافات الطقس)",
        "version": "1.3-r3",
        "size": "640 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "MSN Weather by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/weathermsn/weathermsn.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/weathermsn/weathermsn.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "multiboot-flashonline",
        "name": "MultiBoot FlashOnline",
        "developer": "ElieSat (إيلي سات)",
        "category": "multiboot",
        "family": "",
        "family_title": "",
        "version": "7.1",
        "size": "1.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "MultiBoot FlashOnline by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/multiboot-flashonline/multiboot-flashonline.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/multiboot-flashonline/multiboot-flashonline.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "multicam-adder",
        "name": "MultiCamAdder (CCcam / OSCam / NCam)",
        "developer": "ElieSat (إيلي سات)",
        "category": "softcams",
        "family": "",
        "family_title": "",
        "version": "1.0",
        "size": "620 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "MultiCamAdder (CCcam / OSCam / NCam) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emilnabil/download-plugins/refs/heads/main/MultiCamAdder/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emilnabil/download-plugins/refs/heads/main/MultiCamAdder/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "multistalker-pro",
        "name": "MultiStalker Pro",
        "developer": "ziko",
        "category": "iptv",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "1.9 MB",
        "py": ["py3"],
        "arch": ["arm","aarch64","mips"],
        "images": ["openatv","openpli","openbh","egami","pure2","openspa","openvix","satdreamgr"],
        "description": "MultiStalker Pro by ziko — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/multistalker-pro/multistalkerpro.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/multistalker-pro/multistalkerpro.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "mx-live-fhd-ham",
        "name": "MX Live FHD (Hamdy Ahmed Mod)",
        "developer": "Hamdy Ahmed (Ham-ahmed)",
        "category": "skins",
        "family": "mx-live-fhd",
        "family_title": "MX Live FHD (All Editions)",
        "version": "Latest",
        "size": "7.1 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openbh","openatv","openvix","egami"],
        "description": "MX Live FHD (Hamdy Ahmed Mod) by Hamdy Ahmed (Ham-ahmed) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ham-ahmed/mx/main/Mxlive.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ham-ahmed/mx/main/Mxlive.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "mx-live-fhd-obh",
        "name": "MX Live FHD v2.0 (OpenBH)",
        "developer": "Hamdy Ahmed (Ham-ahmed)",
        "category": "skins",
        "family": "mx-live-fhd",
        "family_title": "MX Live FHD (All Editions)",
        "version": "2.0",
        "size": "7.0 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openbh","openvix"],
        "description": "MX Live FHD v2.0 (OpenBH) by Hamdy Ahmed (Ham-ahmed) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/obh/obh-mx-livefhd-2.0.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/obh/obh-mx-livefhd-2.0.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "mx-prio-fhd",
        "name": "MX Prio FHD (H.Ahmed Xtra Mod)",
        "developer": "Hamdy Ahmed (Ham-ahmed)",
        "category": "skins",
        "family": "",
        "family_title": "",
        "version": "1.0",
        "size": "7.4 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openbh","openatv","openvix","egami"],
        "description": "MX Prio FHD (H.Ahmed Xtra Mod) by Hamdy Ahmed (Ham-ahmed) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "rm -f /tmp/mxprio.tar.gz && wget -q \"--no-check-certificate\" -O /tmp/mxprio.tar.gz https://raw.githubusercontent.com/emil237/skins-enigma2/main/oph/Mx-PrioFHD-xtra_mod-HAhmed.tar.gz && tar -xzf /tmp/mxprio.tar.gz -C / && rm -f /tmp/mxprio.tar.gz",
        "cmd_dpkg": "rm -f /tmp/mxprio.tar.gz && wget -q \"--no-check-certificate\" -O /tmp/mxprio.tar.gz https://raw.githubusercontent.com/emil237/skins-enigma2/main/oph/Mx-PrioFHD-xtra_mod-HAhmed.tar.gz && tar -xzf /tmp/mxprio.tar.gz -C / && rm -f /tmp/mxprio.tar.gz",
        "restart": True,
    },
    {
        "id": "mx-slim-fhd-ashawky",
        "name": "MX Slim FHD (A.Shawky Mod)",
        "developer": "ElieSat (إيلي سات)",
        "category": "skins",
        "family": "mx-slim-fhd",
        "family_title": "MX Slim FHD (All Editions)",
        "version": "1.0",
        "size": "6.1 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openbh","openatv","openvix"],
        "description": "MX Slim FHD (A.Shawky Mod) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "rm -f /tmp/mxslim_as.tar.gz && wget -q \"--no-check-certificate\" -O /tmp/mxslim_as.tar.gz https://gitlab.com/eliesat/skins/-/raw/main/obh/mx-slim-ashawky-1.0.tar.gz && tar -xzf /tmp/mxslim_as.tar.gz -C / && rm -f /tmp/mxslim_as.tar.gz",
        "cmd_dpkg": "rm -f /tmp/mxslim_as.tar.gz && wget -q \"--no-check-certificate\" -O /tmp/mxslim_as.tar.gz https://gitlab.com/eliesat/skins/-/raw/main/obh/mx-slim-ashawky-1.0.tar.gz && tar -xzf /tmp/mxslim_as.tar.gz -C / && rm -f /tmp/mxslim_as.tar.gz",
        "restart": True,
    },
    {
        "id": "mx-slim-fhd-obh",
        "name": "MX Slim Line NP v3.0 FHD",
        "developer": "ElieSat (إيلي سات)",
        "category": "skins",
        "family": "mx-slim-fhd",
        "family_title": "MX Slim FHD (All Editions)",
        "version": "3.0",
        "size": "5.8 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openbh","openatv","openvix"],
        "description": "MX Slim Line NP v3.0 FHD by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "rm -f /tmp/mxslim.ipk && wget -q \"--no-check-certificate\" -O /tmp/mxslim.ipk https://feeds.openbh.net/5.6/sf8008/all/enigma2-plugin-skins-mxslimlinenp_3.0+git529+26cb3cf6+26cb3cf41c-r3.7_all.ipk && opkg install --force-overwrite --force-depends /tmp/mxslim.ipk && rm -f /tmp/mxslim.ipk",
        "cmd_dpkg": "rm -rf /tmp/mxslim_u && mkdir -p /tmp/mxslim_u && wget -q \"--no-check-certificate\" -O /tmp/mxslim_u/s.ipk https://feeds.openbh.net/5.6/sf8008/all/enigma2-plugin-skins-mxslimlinenp_3.0+git529+26cb3cf6+26cb3cf41c-r3.7_all.ipk && (cd /tmp/mxslim_u && ar -x s.ipk && tar -xf data.tar.* -C /) && rm -rf /tmp/mxslim_u",
        "restart": True,
    },
    {
        "id": "my-hits",
        "name": "MyHits (Music, Video Hits & Radio Player)",
        "developer": "popking159",
        "category": "sports_media",
        "family": "",
        "family_title": "",
        "version": "1.0",
        "size": "1.4 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "MyHits (Music, Video Hits & Radio Player) by popking159 — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/popking159/myhits/refs/heads/main/myinstaller.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/popking159/myhits/refs/heads/main/myinstaller.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "mymetrix-fhd",
        "name": "MyMetrixFHD / MetrixHD Mod",
        "developer": "Lululla (Linuxsat)",
        "category": "skins",
        "family": "",
        "family_title": "",
        "version": "4.2",
        "size": "4.5 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openatv","openpli","openbh","egami","pure2","openspa","openvix"],
        "description": "MyMetrixFHD / MetrixHD Mod by Lululla (Linuxsat) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "opkg update && opkg install enigma2-plugin-skins-metrixhd",
        "cmd_dpkg": "apt-get update && apt-get install -y enigma2-plugin-skins-metrixhd",
        "restart": True,
    },
    {
        "id": "es-my-translator",
        "name": "MyTranslator (ElieSat Subtitle Translator)",
        "developer": "ElieSat (إيلي سات)",
        "category": "epg_subtitles",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "1.2 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "MyTranslator (ElieSat Subtitle Translator) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/mytranslator/mytranslator.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/mytranslator/mytranslator.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "bootlogo-nature",
        "name": "Nature 4K UHD Bootlogos",
        "developer": "ElieSat (إيلي سات)",
        "category": "bootlogos",
        "family": "bootlogo-4k-packs",
        "family_title": "4K Bootlogo Packs (باقات الشعارات)",
        "version": "1.0",
        "size": "4.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Nature 4K UHD Bootlogos by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/display/-/raw/main/nature/bootlogos-nature.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/display/-/raw/main/nature/bootlogos-nature.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "ncam-fairbird",
        "name": "NCam Fairbird (Raed Edition)",
        "developer": "fairbird (رائد)",
        "category": "softcams",
        "family": "ncam",
        "family_title": "NCam Emu (All Versions)",
        "version": "15.7-r0",
        "size": "2.0 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "NCam Fairbird (Raed Edition) by fairbird (رائد) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/raed/ncam.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/raed/ncam.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "ncam-emu-mohamed",
        "name": "NCam-Emu Universal",
        "developer": "MOHAMED_OS",
        "category": "softcams",
        "family": "ncam",
        "family_title": "NCam Emu (All Versions)",
        "version": "15.2-r0",
        "size": "2.0 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "NCam-Emu Universal by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ncam.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ncam.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "ncam-icam",
        "name": "NCam-ICam Universal",
        "developer": "MOHAMED_OS",
        "category": "softcams",
        "family": "ncam",
        "family_title": "NCam Emu (All Versions)",
        "version": "15.2-r0",
        "size": "2.1 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "NCam-ICam Universal by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ncam.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ncam.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "neoboot",
        "name": "NeoBoot (MultiBoot)",
        "developer": "ElieSat (إيلي سات)",
        "category": "multiboot",
        "family": "neoboot",
        "family_title": "NeoBoot MultiBoot (All Versions)",
        "version": "9.65",
        "size": "3.2 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "NeoBoot (MultiBoot) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.65.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.65.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "neoboot-duo4k",
        "name": "NeoBoot (Vu+ Duo 4K / 4K SE Edition)",
        "developer": "ElieSat (إيلي سات)",
        "category": "multiboot",
        "family": "neoboot",
        "family_title": "NeoBoot MultiBoot (All Versions)",
        "version": "9.65-duo4k",
        "size": "3.3 MB",
        "py": ["py3","py2"],
        "arch": ["arm"],
        "images": "all",
        "description": "NeoBoot (Vu+ Duo 4K / 4K SE Edition) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-duo4k.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-duo4k.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "neoboot-e2turk",
        "name": "NeoBoot E2Turk Mod Edition",
        "developer": "ElieSat (إيلي سات)",
        "category": "multiboot",
        "family": "neoboot",
        "family_title": "NeoBoot MultiBoot (All Versions)",
        "version": "E2Turk-Mod",
        "size": "4.0 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "NeoBoot E2Turk Mod Edition by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-e2turk.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-e2turk.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "neoboot-lea",
        "name": "NeoBoot LEA Special Edition",
        "developer": "ElieSat (إيلي سات)",
        "category": "multiboot",
        "family": "neoboot",
        "family_title": "NeoBoot MultiBoot (All Versions)",
        "version": "LEA-Mod",
        "size": "4.0 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "NeoBoot LEA Special Edition by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-lea.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-lea.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "neoboot-gutosie",
        "name": "NeoBoot Official (gutosie Master Live)",
        "developer": "ElieSat (إيلي سات)",
        "category": "multiboot",
        "family": "neoboot",
        "family_title": "NeoBoot MultiBoot (All Versions)",
        "version": "9.65+",
        "size": "4.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "NeoBoot Official (gutosie Master Live) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/gutosie/neoboot/master/iNB.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/gutosie/neoboot/master/iNB.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "neoboot-958",
        "name": "NeoBoot v9.58-r3 (Legacy Py2 / Py3)",
        "developer": "ElieSat (إيلي سات)",
        "category": "multiboot",
        "family": "neoboot",
        "family_title": "NeoBoot MultiBoot (All Versions)",
        "version": "9.58-r3",
        "size": "3.7 MB",
        "py": ["py2","py3"],
        "arch": ["all","arm","mips"],
        "images": "all",
        "description": "NeoBoot v9.58-r3 (Legacy Py2 / Py3) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.58-r3.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.58-r3.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "neoboot-960",
        "name": "NeoBoot v9.60 (Classic Stable)",
        "developer": "ElieSat (إيلي سات)",
        "category": "multiboot",
        "family": "neoboot",
        "family_title": "NeoBoot MultiBoot (All Versions)",
        "version": "9.60",
        "size": "3.8 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "NeoBoot v9.60 (Classic Stable) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.60.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.60.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "neoboot-962",
        "name": "NeoBoot v9.62 (ElieSat Stable)",
        "developer": "ElieSat (إيلي سات)",
        "category": "multiboot",
        "family": "neoboot",
        "family_title": "NeoBoot MultiBoot (All Versions)",
        "version": "9.62",
        "size": "3.9 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "NeoBoot v9.62 (ElieSat Stable) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.62.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.62.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "neoboot-965-elsafty",
        "name": "NeoBoot v9.65 (Mod ElSafty Edition)",
        "developer": "ElieSat (إيلي سات)",
        "category": "multiboot",
        "family": "neoboot",
        "family_title": "NeoBoot MultiBoot (All Versions)",
        "version": "9.65-Mod",
        "size": "4.3 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "NeoBoot v9.65 (Mod ElSafty Edition) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emil237/neoboot_v9.65/main/iNB_9.65_mod-elsafty.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emil237/neoboot_v9.65/main/iNB_9.65_mod-elsafty.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "image-neutrino",
        "name": "Neutrino / Tangos Linux TV OS (Live)",
        "developer": "HD Satelit & PKTeam zukonMOD",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "Tangos-Live",
        "size": "Live Mirror",
        "py": ["py3"],
        "arch": ["arm","aarch64"],
        "images": "all",
        "description": "Neutrino / Tangos Linux TV OS (Live) by HD Satelit & PKTeam zukonMOD — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "echo \"[mizou1984] Browse Neutrino Tangos directly inside mizou1984 Store -> Images\"",
        "cmd_dpkg": "echo \"[mizou1984] Browse Neutrino Tangos directly inside mizou1984 Store -> Images\"",
        "restart": False,
    },
    {
        "id": "image-newnigma2",
        "name": "Newnigma2 Weekly OE2.5 / OE2.6 (Dreambox Live)",
        "developer": "HD Satelit & PKTeam zukonMOD",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "OE2.6-Live",
        "size": "Live Mirror",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": ["dreamos"],
        "description": "Newnigma2 Weekly OE2.5 / OE2.6 (Dreambox Live) by HD Satelit & PKTeam zukonMOD — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "echo \"[mizou1984] Browse Newnigma2 directly inside mizou1984 Store -> Images\"",
        "cmd_dpkg": "echo \"[mizou1984] Browse Newnigma2 directly inside mizou1984 Store -> Images\"",
        "restart": False,
    },
    {
        "id": "nitroadvance-fhd",
        "name": "NitroAdvance FHD",
        "developer": "fairbird (رائد)",
        "category": "skins",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "7.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "NitroAdvance FHD by fairbird (رائد) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/nitro/nitro-fhd.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/nitro/nitro-fhd.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "image-nonsolosat",
        "name": "NonSoloSat 33 Py3 & Backups (Live)",
        "developer": "HD Satelit & PKTeam zukonMOD",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "33-Py3",
        "size": "Live Mirror",
        "py": ["py3"],
        "arch": ["arm","aarch64"],
        "images": "all",
        "description": "NonSoloSat 33 Py3 & Backups (Live) by HD Satelit & PKTeam zukonMOD — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "echo \"[mizou1984] Browse NonSoloSat directly inside mizou1984 Store -> Images\"",
        "cmd_dpkg": "echo \"[mizou1984] Browse NonSoloSat directly inside mizou1984 Store -> Images\"",
        "restart": False,
    },
    {
        "id": "channels-novaler-motor",
        "name": "Novaler Motor Settings (All Satellites)",
        "developer": "ElieSat (إيلي سات)",
        "category": "channels",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "1.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Novaler Motor Settings (All Satellites) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/settings/-/raw/main/novaler-motor/novaler-motor.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/settings/-/raw/main/novaler-motor/novaler-motor.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "image-novaler",
        "name": "Novaler OS & 4K Multi-Image Hub (Live Builds & Backups)",
        "developer": "HD Satelit & PKTeam zukonMOD",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "2026-Live",
        "size": "Live Mirror",
        "py": ["py3"],
        "arch": ["arm","aarch64"],
        "images": "all",
        "description": "Novaler OS & 4K Multi-Image Hub (Live Builds & Backups) by HD Satelit & PKTeam zukonMOD — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "echo \"[mizou1984] Browse Novaler OS directly inside mizou1984 Store -> Images\"",
        "cmd_dpkg": "echo \"[mizou1984] Browse Novaler OS directly inside mizou1984 Store -> Images\"",
        "restart": False,
    },
    {
        "id": "oaweather",
        "name": "OAWeather (Weather Plugin)",
        "developer": "ElieSat (إيلي سات)",
        "category": "plugins_hub",
        "family": "weather",
        "family_title": "Weather Plugins (جميع إضافات الطقس)",
        "version": "4.0",
        "size": "920 KB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "OAWeather (Weather Plugin) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/oaweather/oaweather.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/oaweather/oaweather.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "obsidian-fhd-skin",
        "name": "Obsidian-FHD Skin (1080p OLED Dark Telemetry)",
        "developer": "dali44g",
        "category": "skins",
        "family": "",
        "family_title": "",
        "version": "1.5.2",
        "size": "4.6 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Obsidian-FHD Skin (1080p OLED Dark Telemetry) by dali44g — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/dali44g/Obsidian-FHD/main/install.sh -O - | sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/dali44g/Obsidian-FHD/main/install.sh -O - | sh",
        "restart": True,
    },
    {
        "id": "odreamy-fhd",
        "name": "oDreamy-FHD Skin",
        "developer": "fairbird (رائد)",
        "category": "skins",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "7.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "oDreamy-FHD Skin by fairbird (رائد) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/odreamy/odreamy.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/odreamy/odreamy.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "image-openatv",
        "name": "OpenATV Image (8.0 / 8.1 Live — 336+ Boxes)",
        "developer": "ElieSat (إيلي سات)",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "8.0",
        "size": "Auto-Box",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "OpenATV Image (8.0 / 8.1 Live — 336+ Boxes) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); DIR=/media/hdd/images; [ -d /media/hdd ] || DIR=/media/usb/images; [ -d /media/usb ] || [ -d /media/hdd ] || DIR=/tmp/images; mkdir -p $DIR; echo \"[mizou1984] OpenATV Image Fetcher | Box: $BOX | Save: $DIR\"; FILE=$(wget -qO- --no-check-certificate https://images.mynonpublic.com/openatv/7.5.1/index.php?open=$BOX | grep -oE \"openatv-7\\.5\\.1-[0-9A-Za-z._-]+\\.zip\" | head -n 1); if [ -n \"$FILE\" ]; then echo \"[mizou1984] Downloading $FILE ...\"; wget --no-check-certificate -O \"$DIR/$FILE\" \"https://images.mynonpublic.com/openatv/7.5.1/$BOX/$FILE\" && echo \"[mizou1984] Saved to $DIR/$FILE — Flash via Menu > Setup > Software Management > Flash Online!\"; else echo \"[mizou1984] Box $BOX: Visit https://images.mynonpublic.com/openatv/7.5.1/index.php?open=$BOX\"; fi",
        "cmd_dpkg": "echo \"[mizou1984] OpenATV Official Portal: https://images.mynonpublic.com/openatv/7.5.1/\"",
        "restart": False,
    },
    {
        "id": "image-openbh",
        "name": "OpenBH Image (6.0 Live — All Boxes)",
        "developer": "ElieSat (إيلي سات)",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "6.0",
        "size": "Auto-Box",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "OpenBH Image (6.0 Live — All Boxes) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); DIR=/media/hdd/images; [ -d /media/hdd ] || DIR=/media/usb/images; [ -d /media/usb ] || [ -d /media/hdd ] || DIR=/tmp/images; mkdir -p $DIR; echo \"[mizou1984] OpenBH Image Fetcher | Box: $BOX | Save: $DIR\"; FILE=$(wget -qO- --no-check-certificate https://images.openbh.net/index.php?open=$BOX | grep -oE \"openbh-[0-9A-Za-z._-]+\\.zip\" | head -n 1); if [ -n \"$FILE\" ]; then echo \"[mizou1984] Downloading $FILE ...\"; wget --no-check-certificate -O \"$DIR/$FILE\" \"https://images.openbh.net/$BOX/$FILE\" && echo \"[mizou1984] Saved to $DIR/$FILE — Flash via Image Manager / Flash Online!\"; else echo \"[mizou1984] Box $BOX: Visit https://images.openbh.net or install Image Downloader plugin from this menu.\"; fi",
        "cmd_dpkg": "echo \"[mizou1984] OpenBH Official Portal: https://images.openbh.net\"",
        "restart": False,
    },
    {
        "id": "open-cam-view",
        "name": "OpenCamView v2.0.3 (IP Cameras RTSP/ONVIF Viewer)",
        "developer": "OliOli2013 (AIO Panel)",
        "category": "system_tools",
        "family": "",
        "family_title": "",
        "version": "2.0.3",
        "size": "1.5 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "OpenCamView v2.0.3 (IP Cameras RTSP/ONVIF Viewer) by OliOli2013 (AIO Panel) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/OliOli2013/OpenCamView-Plugin/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/OliOli2013/OpenCamView-Plugin/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "image-opendroid",
        "name": "OpenDroid Image (8.1.2 Live — All Boxes)",
        "developer": "ElieSat (إيلي سات)",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "8.1.2",
        "size": "Auto-Box",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "OpenDroid Image (8.1.2 Live — All Boxes) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); echo \"[mizou1984] OpenDroid 7.5 | Box: $BOX | Official Portal: https://opendroid.org\"; echo \"Install Image Downloader plugin above for direct TV flashing.\"",
        "cmd_dpkg": "echo \"[mizou1984] OpenDroid Official Portal: https://opendroid.org\"",
        "restart": False,
    },
    {
        "id": "image-openhdf",
        "name": "OpenHDF Image (7.5 Live — 74+ Boxes)",
        "developer": "ElieSat (إيلي سات)",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "7.5",
        "size": "Auto-Box",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "OpenHDF Image (7.5 Live — 74+ Boxes) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); DIR=/media/hdd/images; [ -d /media/hdd ] || DIR=/media/usb/images; [ -d /media/usb ] || [ -d /media/hdd ] || DIR=/tmp/images; mkdir -p $DIR; echo \"[mizou1984] OpenHDF Fetcher | Box: $BOX | Save: $DIR\"; FILE=$(wget -qO- --no-check-certificate https://v73.hdfreaks.cc/$BOX/ | grep -oE \"openhdf-[0-9A-Za-z._-]+\\.zip\" | tail -n 1); if [ -n \"$FILE\" ]; then echo \"[mizou1984] Downloading $FILE ...\"; wget --no-check-certificate -O \"$DIR/$FILE\" \"https://v73.hdfreaks.cc/$BOX/$FILE\" && echo \"[mizou1984] Saved to $DIR/$FILE!\"; else echo \"[mizou1984] Box $BOX: Visit https://v73.hdfreaks.cc/$BOX/\"; fi",
        "cmd_dpkg": "echo \"[mizou1984] OpenHDF Official Portal: https://v73.hdfreaks.cc/\"",
        "restart": False,
    },
    {
        "id": "openmultiboot",
        "name": "OpenMultiboot",
        "developer": "ElieSat (إيلي سات)",
        "category": "multiboot",
        "family": "",
        "family_title": "",
        "version": "2.6",
        "size": "1.2 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "OpenMultiboot by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/openmultiboot/openmultiboot-2.6.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/openmultiboot/openmultiboot-2.6.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "image-openpli",
        "name": "OpenPLi Image (9.2 Live — All Boxes)",
        "developer": "ElieSat (إيلي سات)",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "9.2",
        "size": "Auto-Box",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "OpenPLi Image (9.2 Live — All Boxes) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); DIR=/media/hdd/images; [ -d /media/hdd ] || DIR=/media/usb/images; [ -d /media/usb ] || [ -d /media/hdd ] || DIR=/tmp/images; mkdir -p $DIR; echo \"[mizou1984] OpenPLi Image Fetcher | Box: $BOX | Save: $DIR\"; FILE=$(wget -qO- --no-check-certificate https://downloads.openpli.org/builds/$BOX/ | grep -oE \"openpli-[0-9A-Za-z._-]+\\.zip\" | head -n 1); if [ -n \"$FILE\" ]; then echo \"[mizou1984] Downloading $FILE ...\"; wget --no-check-certificate -O \"$DIR/$FILE\" \"https://downloads.openpli.org/builds/$BOX/$FILE\" && echo \"[mizou1984] Saved to $DIR/$FILE — Flash via Image Manager / ofgwrite!\"; else echo \"[mizou1984] Box $BOX: Visit https://openpli.org/download or use Image Downloader plugin in this menu.\"; fi",
        "cmd_dpkg": "echo \"[mizou1984] OpenPLi Official Portal: https://openpli.org/download\"",
        "restart": False,
    },
    {
        "id": "openplus-1080-openspa",
        "name": "OpenPlus 1080 FHD (OpenSPA Official)",
        "developer": "OpenSPA Team (JR)",
        "category": "skins",
        "family": "openplus-fhd",
        "family_title": "OpenPlus FHD (All Editions)",
        "version": "1.0",
        "size": "5.9 MB",
        "py": ["py3"],
        "arch": ["arm","mips"],
        "images": ["openspa","openatv"],
        "description": "OpenPlus 1080 FHD (OpenSPA Official) by OpenSPA Team (JR) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "ARCH=$(uname -m); if echo \"$ARCH\" | grep -qiE \"mips\"; then BASE=\"https://openspa.webhop.info/feeds/8.6/vuduo2/mips32el\"; SFX=\"mips32el\"; else BASE=\"https://openspa.webhop.info/feeds/8.6/sf8008/cortexa15hf-neon-vfpv4\"; SFX=\"cortexa15hf-neon-vfpv4\"; fi; mkdir -p /tmp/op1080 && for P in \"components-jrlg_1.1+git0+692385a83b-r0_${SFX}.ipk\" \"openspa-components_1.2+git0+692385a83b-r0_${SFX}.ipk\" \"enigma2-plugin-extensions-openplusskinpanel_1.0+git0+692385a83b-r0_${SFX}.ipk\" \"enigma2-plugin-skins-openplus1080_1.0+git0+692385a83b-r0_${SFX}.ipk\"; do wget -q \"--no-check-certificate\" -O \"/tmp/op1080/$P\" \"$BASE/$P\"; done && opkg install --force-overwrite --force-depends --force-architecture /tmp/op1080/*.ipk && rm -rf /tmp/op1080",
        "cmd_dpkg": "echo \"[mizou1984] OpenPlus 1080 requires an opkg Enigma2 image (OpenSPA recommended).\" && exit 1",
        "restart": True,
    },
    {
        "id": "openplus-hd-raed",
        "name": "OpenPlus FHD Mod by RAED",
        "developer": "fairbird (رائد)",
        "category": "skins",
        "family": "openplus-fhd",
        "family_title": "OpenPlus FHD (All Editions)",
        "version": "2.0",
        "size": "6.2 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "OpenPlus FHD Mod by RAED by fairbird (رائد) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "rm -f /tmp/openplus_raed.ipk && wget -q \"--no-check-certificate\" -O /tmp/openplus_raed.ipk https://raw.githubusercontent.com/emil237/skins-openatv/main/Skin-OpenPlusHD-MOD-By-RAED.ipk && opkg install --force-overwrite --force-depends /tmp/openplus_raed.ipk && rm -f /tmp/openplus_raed.ipk",
        "cmd_dpkg": "rm -rf /tmp/op_raed && mkdir -p /tmp/op_raed && wget -q \"--no-check-certificate\" -O /tmp/op_raed/s.ipk https://raw.githubusercontent.com/emil237/skins-openatv/main/Skin-OpenPlusHD-MOD-By-RAED.ipk && (cd /tmp/op_raed && ar -x s.ipk && tar -xf data.tar.* -C /) && rm -rf /tmp/op_raed",
        "restart": True,
    },
    {
        "id": "image-openspa",
        "name": "OpenSPA Image (Live — All Boxes)",
        "developer": "ElieSat (إيلي سات)",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "8.5",
        "size": "Auto-Box",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "OpenSPA Image (Live — All Boxes) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); DIR=/media/hdd/images; [ -d /media/hdd ] || DIR=/media/usb/images; [ -d /media/usb ] || [ -d /media/hdd ] || DIR=/tmp/images; mkdir -p $DIR; echo \"[mizou1984] OpenSPA 8.4 | Box: $BOX | Portal: https://openspa.webhop.info\"; echo \"Install Image Downloader plugin above to flash OpenSPA directly online.\"",
        "cmd_dpkg": "echo \"[mizou1984] OpenSPA Official Portal: https://openspa.webhop.info\"",
        "restart": False,
    },
    {
        "id": "image-openvision",
        "name": "OpenVision 13.1 / 12.2 (Live — 300+ Boxes)",
        "developer": "HD Satelit & PKTeam zukonMOD",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "13.1-Live",
        "size": "Live Mirror",
        "py": ["py3"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "OpenVision 13.1 / 12.2 (Live — 300+ Boxes) by HD Satelit & PKTeam zukonMOD — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "echo \"[mizou1984] Browse OpenVision directly inside mizou1984 Store -> Images\"",
        "cmd_dpkg": "echo \"[mizou1984] Browse OpenVision directly inside mizou1984 Store -> Images\"",
        "restart": False,
    },
    {
        "id": "image-openvix",
        "name": "OpenViX Image (6.9 Live — 71+ Boxes)",
        "developer": "ElieSat (إيلي سات)",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "6.9.007",
        "size": "Auto-Box",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "OpenViX Image (6.9 Live — 71+ Boxes) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); echo \"[mizou1984] OpenViX 6.7 | Box: $BOX | Official Downloads: https://www.openvix.co.uk/index.php/downloads/\"; echo \"Install Image Downloader plugin in this menu for one-click online flashing.\"",
        "cmd_dpkg": "echo \"[mizou1984] OpenViX Official Portal: https://www.openvix.co.uk/index.php/downloads/\"",
        "restart": False,
    },
    {
        "id": "oscam-audi06-11578",
        "name": "OSCam 11578-r798 Legacy (Py2 / OE2.0)",
        "developer": "ElieSat (إيلي سات)",
        "category": "softcams",
        "family": "oscam",
        "family_title": "OSCam Emu (All Versions)",
        "version": "11578-r798",
        "size": "1.7 MB",
        "py": ["py2","py3"],
        "arch": ["arm","mips"],
        "images": "all",
        "description": "OSCam 11578-r798 Legacy (Py2 / OE2.0) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/audi06_19/oscam-11578.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/audi06_19/oscam-11578.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "oscam-linuxsat25-11725",
        "name": "OSCam 11725-r798 Classic (Linuxsat25)",
        "developer": "Lululla (Linuxsat)",
        "category": "softcams",
        "family": "oscam",
        "family_title": "OSCam Emu (All Versions)",
        "version": "11725-r798",
        "size": "1.8 MB",
        "py": ["py3","py2"],
        "arch": ["arm","mips"],
        "images": "all",
        "description": "OSCam 11725-r798 Classic (Linuxsat25) by Lululla (Linuxsat) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/linuxsat25/oscam.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/linuxsat25/oscam.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "oscam-samur",
        "name": "OSCam Samur Edition",
        "developer": "Levi45",
        "category": "softcams",
        "family": "oscam",
        "family_title": "OSCam Emu (All Versions)",
        "version": "11838-r802",
        "size": "2.1 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "OSCam Samur Edition by Levi45 — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/samur/oscam.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/samur/oscam.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "oscam-status",
        "name": "OSCam Status Viewer",
        "developer": "ElieSat (إيلي سات)",
        "category": "softcams",
        "family": "",
        "family_title": "",
        "version": "7.0",
        "size": "580 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "OSCam Status Viewer by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/oscam-status/oscam-status.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/oscam-status/oscam-status.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "oscam-levi-11827",
        "name": "OSCam-Emu 11827-r802 (Levi45)",
        "developer": "Levi45",
        "category": "softcams",
        "family": "oscam",
        "family_title": "OSCam Emu (All Versions)",
        "version": "11827-r802",
        "size": "2.0 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "OSCam-Emu 11827-r802 (Levi45) by Levi45 — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam-11827.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam-11827.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "oscam-youchie-11886",
        "name": "OSCam-Emu 11886-r803 (Youchie Edition)",
        "developer": "ElieSat (إيلي سات)",
        "category": "softcams",
        "family": "oscam",
        "family_title": "OSCam Emu (All Versions)",
        "version": "11886-r803",
        "size": "2.1 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "OSCam-Emu 11886-r803 (Youchie Edition) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/youchie/oscam.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/youchie/oscam.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "oscam-levi-11887",
        "name": "OSCam-Emu 11887-r803 (Levi45)",
        "developer": "Levi45",
        "category": "softcams",
        "family": "oscam",
        "family_title": "OSCam Emu (All Versions)",
        "version": "11887-r803",
        "size": "4.9 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "OSCam-Emu 11887-r803 (Levi45) by Levi45 — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "rm -f /tmp/oscam-11887.ipk && (wget --no-check-certificate -q -O /tmp/oscam-11887.ipk https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam-11887-emu-803.ipk || curl -fsSLk -o /tmp/oscam-11887.ipk https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam-11887-emu-803.ipk) && opkg install --force-overwrite --force-reinstall /tmp/oscam-11887.ipk && rm -f /tmp/oscam-11887.ipk",
        "cmd_dpkg": "rm -f /tmp/oscam-11887.deb && (wget --no-check-certificate -q -O /tmp/oscam-11887.deb https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam-11887-emu-803.deb || curl -fsSLk -o /tmp/oscam-11887.deb https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam-11887-emu-803.deb) && dpkg -i --force-overwrite /tmp/oscam-11887.deb && apt-get -f install -y && rm -f /tmp/oscam-11887.deb",
        "restart": False,
    },
    {
        "id": "oscam-levi-11950",
        "name": "OSCam-Emu 11950-r803 (Levi45 Universal)",
        "developer": "Levi45",
        "category": "softcams",
        "family": "oscam",
        "family_title": "OSCam Emu (All Versions)",
        "version": "11950-r803",
        "size": "2.2 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "OSCam-Emu 11950-r803 (Levi45 Universal) by Levi45 — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "oscam-emu-mohamed",
        "name": "OSCam-Emu Universal",
        "developer": "MOHAMED_OS",
        "category": "softcams",
        "family": "oscam",
        "family_title": "OSCam Emu (All Versions)",
        "version": "11950-r802",
        "size": "2.1 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "OSCam-Emu Universal by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/oscam.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/oscam.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "oscam-icam",
        "name": "OSCam-ICam (Sky DE/IT/UK)",
        "developer": "MOHAMED_OS",
        "category": "softcams",
        "family": "oscam",
        "family_title": "OSCam Emu (All Versions)",
        "version": "v20-icam",
        "size": "2.2 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "OSCam-ICam (Sky DE/IT/UK) by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/kite888/oscamicamall-kite888.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/kite888/oscamicamall-kite888.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "oscam-icam-11838",
        "name": "OSCam-ICam 11838 Classic (Kite888)",
        "developer": "ElieSat (إيلي سات)",
        "category": "softcams",
        "family": "oscam",
        "family_title": "OSCam Emu (All Versions)",
        "version": "11838-icam",
        "size": "2.1 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "OSCam-ICam 11838 Classic (Kite888) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/kite888/oscamicamnew-11838.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/kite888/oscamicamnew-11838.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "oscam-icam-11886",
        "name": "OSCam-ICam New 11886 (Kite888)",
        "developer": "ElieSat (إيلي سات)",
        "category": "softcams",
        "family": "oscam",
        "family_title": "OSCam Emu (All Versions)",
        "version": "11886-icam",
        "size": "2.2 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "OSCam-ICam New 11886 (Kite888) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/kite888/oscamicamnew-kite888.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/kite888/oscamicamnew-kite888.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "oscam-audi06-11833",
        "name": "OSCam-Smod 11833-r802 (Audi06_19)",
        "developer": "ElieSat (إيلي سات)",
        "category": "softcams",
        "family": "oscam",
        "family_title": "OSCam Emu (All Versions)",
        "version": "11833-r802",
        "size": "2.0 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "OSCam-Smod 11833-r802 (Audi06_19) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/audi06_19/oscam-11833.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/audi06_19/oscam-11833.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "oscam-smod",
        "name": "OSCam-Smod Universal",
        "developer": "MOHAMED_OS",
        "category": "softcams",
        "family": "oscam",
        "family_title": "OSCam Emu (All Versions)",
        "version": "11945-r802",
        "size": "1.9 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "OSCam-Smod Universal by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/audi06_19/oscam.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/audi06_19/oscam.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "pd1loi-fhd",
        "name": "PD1LOI-FullHD Skin",
        "developer": "Lululla (Linuxsat)",
        "category": "skins",
        "family": "",
        "family_title": "",
        "version": "2.8",
        "size": "3.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openpli","openatv","openbh","egami","pure2","openspa","satdreamgr"],
        "description": "PD1LOI-FullHD Skin by Lululla (Linuxsat) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "opkg update && opkg install enigma2-plugin-skins-pd1loi-hd-night",
        "cmd_dpkg": "apt-get update && apt-get install -y enigma2-plugin-skins-pd1loi-hd-night",
        "restart": True,
    },
    {
        "id": "permanent-clock",
        "name": "PermanentClock",
        "developer": "Lululla (Linuxsat)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "2.1",
        "size": "160 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "PermanentClock by Lululla (Linuxsat) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "opkg install enigma2-plugin-extensions-permanentclock",
        "cmd_dpkg": "apt-get install -y enigma2-plugin-extensions-permanentclock",
        "restart": True,
    },
    {
        "id": "picon-updater",
        "name": "Picon Updater",
        "developer": "ElieSat (إيلي سات)",
        "category": "picons_feeds",
        "family": "",
        "family_title": "",
        "version": "1.9.0",
        "size": "1.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Picon Updater by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "opkg install enigma2-plugin-extensions-piconsupdater || wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/piconinstaller/piconinstaller.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/piconinstaller/piconinstaller.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "plugins-panel-lululla",
        "name": "Plugins Panel by Lululla",
        "developer": "Lululla (Linuxsat)",
        "category": "panels",
        "family": "",
        "family_title": "",
        "version": "2.8",
        "size": "2.6 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Plugins Panel by Lululla by Lululla (Linuxsat) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/pluginspanel/pluginspanel.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/pluginspanel/pluginspanel.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "powercam-ncam-mohamed",
        "name": "PowerCam + NCam Universal (MOHAMED_OS)",
        "developer": "MOHAMED_OS",
        "category": "softcams",
        "family": "powercam",
        "family_title": "PowerCam (All Versions)",
        "version": "Latest",
        "size": "2.0 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "PowerCam + NCam Universal (MOHAMED_OS) by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/powercam-ncam.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/powercam-ncam.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "powercam-oscam-11991",
        "name": "PowerCam + OSCam 11991-emu-r802 (Ham-ahmed)",
        "developer": "Hamdy Ahmed (Ham-ahmed)",
        "category": "softcams",
        "family": "powercam",
        "family_title": "PowerCam (All Versions)",
        "version": "11991-r802",
        "size": "2.1 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "PowerCam + OSCam 11991-emu-r802 (Ham-ahmed) by Hamdy Ahmed (Ham-ahmed) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ham-ahmed/2711/main/powercam-oscam_11991-emu-r802.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ham-ahmed/2711/main/powercam-oscam_11991-emu-r802.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "powercam",
        "name": "PowerCam Universal (MOHAMED_OS / ElieSat)",
        "developer": "MOHAMED_OS",
        "category": "softcams",
        "family": "powercam",
        "family_title": "PowerCam (All Versions)",
        "version": "3.0-11950",
        "size": "2.0 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "PowerCam Universal (MOHAMED_OS / ElieSat) by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/powercam.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/powercam.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "powercam-30-ipk",
        "name": "PowerCam v3.0 Official Package (IPK/DEB)",
        "developer": "Emil Nabil (Emil237)",
        "category": "softcams",
        "family": "powercam",
        "family_title": "PowerCam (All Versions)",
        "version": "3.0",
        "size": "1.8 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "PowerCam v3.0 Official Package (IPK/DEB) by Emil Nabil (Emil237) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "rm -f /tmp/powercam.ipk && wget -q \"--no-check-certificate\" -O /tmp/powercam.ipk https://raw.githubusercontent.com/emil237/Cam_Emulator/main/enigma2-plugin-softcams-powercam_3.0_all.ipk && opkg install --force-overwrite --force-reinstall /tmp/powercam.ipk && rm -f /tmp/powercam.ipk",
        "cmd_dpkg": "rm -f /tmp/powercam.deb && wget -q \"--no-check-certificate\" -O /tmp/powercam.deb https://raw.githubusercontent.com/emil237/Cam_Emulator/main/enigma2-plugin-softcams-powercam_3.0_all.deb && dpkg -i --force-overwrite /tmp/powercam.deb && apt-get -f install -y && rm -f /tmp/powercam.deb",
        "restart": False,
    },
    {
        "id": "pulse-softcam-updater",
        "name": "Pulse SoftCam Key Updater (Plugin GUI)",
        "developer": "ElieSat (إيلي سات)",
        "category": "softcams",
        "family": "softcam-key",
        "family_title": "SoftCam.Key Updater (All Editions)",
        "version": "2.1",
        "size": "0.7 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Pulse SoftCam Key Updater (Plugin GUI) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/pulsesoftcamupdater/pulsesoftcamupdater.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/pulsesoftcamupdater/pulsesoftcamupdater.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "image-pure2",
        "name": "PurE2 Image (7.6 Live — All Boxes)",
        "developer": "ElieSat (إيلي سات)",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "7.6",
        "size": "Auto-Box",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "PurE2 Image (7.6 Live — All Boxes) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); echo \"[mizou1984] PurE2 7.4 | Box: $BOX | Official Portal: https://www.pur-e2.club/OU/images/7.4/\"; echo \"Tip: Use Image Downloader plugin above to flash PurE2 directly from TV.\"",
        "cmd_dpkg": "echo \"[mizou1984] PurE2 Official Portal: https://www.pur-e2.club/OU/images/7.4/\"",
        "restart": False,
    },
    {
        "id": "quran-karim",
        "name": "Quran Karim (القرآن الكريم)",
        "developer": "fairbird (رائد)",
        "category": "plugins_hub",
        "family": "quran-readers",
        "family_title": "Quran Readers (القرآن الكريم)",
        "version": "2.2",
        "size": "2.2 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Quran Karim (القرآن الكريم) by fairbird (رائد) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/quran-karim/quran-karim.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/quran-karim/quran-karim.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "quran-mizouh",
        "name": "Quran Reader - mizouh (قارئ القرآن)",
        "developer": "mizouh / mizou1984 (قارئ القرآن و MizouScreenShot)",
        "category": "plugins_hub",
        "family": "quran-readers",
        "family_title": "Quran Readers (القرآن الكريم)",
        "version": "3.3.0",
        "size": "2.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Quran Reader - mizouh (قارئ القرآن) by mizouh / mizou1984 (قارئ القرآن و MizouScreenShot) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/mizouh1984/quran_mizouh/main/install_quran_mizouh_allinone.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/mizouh1984/quran_mizouh/main/install_quran_mizouh_allinone.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "raed-black-picon",
        "name": "Raed Black Picon (Read Black Picon)",
        "developer": "fairbird (رائد)",
        "category": "picons_feeds",
        "family": "raed-picons",
        "family_title": "Raed Picons (Black & White)",
        "version": "2026.11",
        "size": "14.5 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Raed Black Picon (Read Black Picon) by fairbird (رائد) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/fairbird/RaedQuickSignal/main/picons/installerBlackPicons.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/fairbird/RaedQuickSignal/main/picons/installerBlackPicons.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "raed-white-picon",
        "name": "Raed White Picon (Read White Picon)",
        "developer": "fairbird (رائد)",
        "category": "picons_feeds",
        "family": "raed-picons",
        "family_title": "Raed Picons (Black & White)",
        "version": "2026.11",
        "size": "14.2 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Raed White Picon (Read White Picon) by fairbird (رائد) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/fairbird/RaedQuickSignal/main/picons/installerWhitePicons.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/fairbird/RaedQuickSignal/main/picons/installerWhitePicons.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "raedquicksignal",
        "name": "RaedQuickSignal",
        "developer": "fairbird (رائد)",
        "category": "system_tools",
        "family": "",
        "family_title": "",
        "version": "19.0",
        "size": "1.9 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "RaedQuickSignal by fairbird (رائد) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/fairbird/RaedQuickSignal/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/fairbird/RaedQuickSignal/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "bootlogo-ramadan",
        "name": "Ramadan & Islamic Bootlogos",
        "developer": "ElieSat (إيلي سات)",
        "category": "bootlogos",
        "family": "bootlogo-4k-packs",
        "family_title": "4K Bootlogo Packs (باقات الشعارات)",
        "version": "1.0",
        "size": "3.7 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Ramadan & Islamic Bootlogos by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/display/-/raw/main/ramadan/bootlogos-ramadan.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/display/-/raw/main/ramadan/bootlogos-ramadan.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "red-knight-fhd",
        "name": "Red Knight FHD",
        "developer": "ElieSat (إيلي سات)",
        "category": "skins",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "6.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Red Knight FHD by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/red-knight-fhd/red-knight-fhd.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/red-knight-fhd/red-knight-fhd.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "revcam",
        "name": "RevCam V2 Universal (الراف كام)",
        "developer": "MOHAMED_OS",
        "category": "softcams",
        "family": "",
        "family_title": "",
        "version": "11950-sup",
        "size": "1.7 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "RevCam V2 Universal (الراف كام) by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/supcam-oscam.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/supcam-oscam.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "rytec-epg-sources",
        "name": "Rytec EPG Sources Pack",
        "developer": "Dorik1972 & ZadMario",
        "category": "epg_subtitles",
        "family": "",
        "family_title": "",
        "version": "2026.11",
        "size": "240 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Rytec EPG Sources Pack by Dorik1972 & ZadMario — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "opkg install enigma2-plugin-extensions-epgimport-rytec",
        "cmd_dpkg": "apt-get install -y enigma2-plugin-extensions-epgimport-rytec",
        "restart": False,
    },
    {
        "id": "image-satdreamgr",
        "name": "SatDreamGR 8 (OpenPLi-Core Official Live)",
        "developer": "HD Satelit & PKTeam zukonMOD",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "8.0-Live",
        "size": "Live Mirror",
        "py": ["py3"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "SatDreamGR 8 (OpenPLi-Core Official Live) by HD Satelit & PKTeam zukonMOD — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "echo \"[mizou1984] Browse SatDreamGR 8 directly inside mizou1984 Store -> Images\"",
        "cmd_dpkg": "echo \"[mizou1984] Browse SatDreamGR 8 directly inside mizou1984 Store -> Images\"",
        "restart": False,
    },
    {
        "id": "image-satlodge",
        "name": "SatLodge 9.0 Team Image (Live)",
        "developer": "HD Satelit & PKTeam zukonMOD",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "9.0-Live",
        "size": "Live Mirror",
        "py": ["py3"],
        "arch": ["arm","aarch64"],
        "images": "all",
        "description": "SatLodge 9.0 Team Image (Live) by HD Satelit & PKTeam zukonMOD — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "echo \"[mizou1984] Browse SatLodge 9.0 directly inside mizou1984 Store -> Images\"",
        "cmd_dpkg": "echo \"[mizou1984] Browse SatLodge 9.0 directly inside mizou1984 Store -> Images\"",
        "restart": False,
    },
    {
        "id": "satvenus-panel",
        "name": "SatVenus Panel",
        "developer": "TunisiaSat & SatVenus Team",
        "category": "panels",
        "family": "",
        "family_title": "",
        "version": "7.3.3",
        "size": "1.9 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "SatVenus Panel by TunisiaSat & SatVenus Team — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/satvenuspanel/satvenuspanel.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/satvenuspanel/satvenuspanel.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "screen-grab",
        "name": "Screen Grab (CiefpScreenGrab)",
        "developer": "Pavel Čief (Ciefp / CIFP)",
        "category": "plugins_hub",
        "family": "screen-grab",
        "family_title": "Screen Grabbers (التقاط الشاشة)",
        "version": "1.5",
        "size": "780 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Screen Grab (CiefpScreenGrab) by Pavel Čief (Ciefp / CIFP) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpScreenGrab/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/ciefp/CiefpScreenGrab/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "screen-grabber",
        "name": "ScreenGrabber",
        "developer": "ElieSat (إيلي سات)",
        "category": "plugins_hub",
        "family": "screen-grab",
        "family_title": "Screen Grabbers (التقاط الشاشة)",
        "version": "3.2",
        "size": "640 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "ScreenGrabber by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/screengrabber/screengrabber.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/screengrabber/screengrabber.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "server-eaglesat",
        "name": "Server EagleSat (Free Servers)",
        "developer": "ElieSat (إيلي سات)",
        "category": "softcams",
        "family": "",
        "family_title": "",
        "version": "1.1",
        "size": "740 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Server EagleSat (Free Servers) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/servereaglesat/servereaglesat.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/servereaglesat/servereaglesat.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "server-coloring",
        "name": "ServerColoring (Yassin7 / Fury)",
        "developer": "Yassin7 & Fury (ServerColoring)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "520 KB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "ServerColoring (Yassin7 / Fury) by Yassin7 & Fury (ServerColoring) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/islam-2412/ServerColoring/main/fury/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/islam-2412/ServerColoring/main/fury/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "serviceapp",
        "name": "ServiceApp (Exteplayer3 / Gstplayer)",
        "developer": "Dorik1972 & ZadMario",
        "category": "system_tools",
        "family": "",
        "family_title": "",
        "version": "0.5+git218",
        "size": "1.5 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": ["openatv","openpli","openbh","egami","pure2","openspa","openvix","vti","satdreamgr"],
        "description": "ServiceApp (Exteplayer3 / Gstplayer) by Dorik1972 & ZadMario — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "opkg update && opkg install enigma2-plugin-systemplugins-serviceapp exteplayer3 gstplayer",
        "cmd_dpkg": "apt-get update && apt-get install -y enigma2-plugin-systemplugins-serviceapp exteplayer3",
        "restart": True,
    },
    {
        "id": "shoot-your-screen",
        "name": "ShootYourScreen",
        "developer": "ElieSat (إيلي سات)",
        "category": "plugins_hub",
        "family": "screen-grab",
        "family_title": "Screen Grabbers (التقاط الشاشة)",
        "version": "0.3",
        "size": "420 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "ShootYourScreen by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/shootyourscreen/shootyourscreen.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/shootyourscreen/shootyourscreen.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "simple-zoom-panel",
        "name": "Simple Zoom Panel (Free Servers)",
        "developer": "ElieSat (إيلي سات)",
        "category": "softcams",
        "family": "zoom-freeserver",
        "family_title": "Zoom FreeServer (All Versions)",
        "version": "2.3.2",
        "size": "1.3 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Simple Zoom Panel (Free Servers) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/simple-zoom-panel/simple-zoom-panel.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/simple-zoom-panel/simple-zoom-panel.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "simply-cams",
        "name": "SimplyCams (Multi-Emu & Server Config Manager)",
        "developer": "reali22 (Ahmed Mohammed Abbas)",
        "category": "softcams",
        "family": "",
        "family_title": "",
        "version": "1.0",
        "size": "0.9 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "SimplyCams (Multi-Emu & Server Config Manager) by reali22 (Ahmed Mohammed Abbas) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplycams/1.0/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplycams/1.0/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "simply-scores",
        "name": "SimplyScores (TikTok Goal Highlights & Live Scores)",
        "developer": "reali22 (Ahmed Mohammed Abbas)",
        "category": "sports_media",
        "family": "",
        "family_title": "",
        "version": "1.0",
        "size": "0.8 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "SimplyScores (TikTok Goal Highlights & Live Scores) by reali22 (Ahmed Mohammed Abbas) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ahmed-Mohammed-Abbas/SimplyScores/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ahmed-Mohammed-Abbas/SimplyScores/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "simply-sports",
        "name": "SimplySports v7.4 (Live Matches, Arena & AI Commentary)",
        "developer": "reali22 (Ahmed Mohammed Abbas)",
        "category": "sports_media",
        "family": "",
        "family_title": "",
        "version": "7.4",
        "size": "3.5 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "SimplySports v7.4 (Live Matches, Arena & AI Commentary) by reali22 (Ahmed Mohammed Abbas) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplysports/7.4/simplysports_7.4.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplysports/7.4/simplysports_7.4.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "simply-sports-bar",
        "name": "SimplySportsBar (Live Football Ticker Over TV)",
        "developer": "reali22 (Ahmed Mohammed Abbas)",
        "category": "sports_media",
        "family": "",
        "family_title": "",
        "version": "1.3.1",
        "size": "0.6 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "SimplySportsBar (Live Football Ticker Over TV) by reali22 (Ahmed Mohammed Abbas) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "rm -f /tmp/simplysportsbar.ipk && (wget -q --no-check-certificate -O /tmp/simplysportsbar.ipk \"https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplysportsbar/1.3.1/enigma2-plugin-extensions-simplysportsbar_1.3.1_all.ipk\" || curl -fsSLk -o /tmp/simplysportsbar.ipk \"https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplysportsbar/1.3.1/enigma2-plugin-extensions-simplysportsbar_1.3.1_all.ipk\") && opkg install --force-overwrite --force-reinstall /tmp/simplysportsbar.ipk && rm -f /tmp/simplysportsbar.ipk",
        "cmd_dpkg": "rm -f /tmp/simplysportsbar.ipk && (wget -q --no-check-certificate -O /tmp/simplysportsbar.ipk \"https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplysportsbar/1.3.1/enigma2-plugin-extensions-simplysportsbar_1.3.1_all.ipk\" || curl -fsSLk -o /tmp/simplysportsbar.ipk \"https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplysportsbar/1.3.1/enigma2-plugin-extensions-simplysportsbar_1.3.1_all.ipk\") && mkdir -p /tmp/ssb_ext && cd /tmp/ssb_ext && ar x /tmp/simplysportsbar.ipk && (tar -xzf data.tar.* -C / 2>/dev/null || tar -xJf data.tar.* -C / 2>/dev/null) && rm -rf /tmp/simplysportsbar.ipk /tmp/ssb_ext",
        "restart": True,
    },
    {
        "id": "skyblue-display-studio",
        "name": "Sky Blue Display Studio (LCD/VFD Display Skins)",
        "developer": "ElieSat (إيلي سات)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "2.4",
        "size": "4.6 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Sky Blue Display Studio (LCD/VFD Display Skins) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "rm -f /tmp/enigma2-display-skins.ipk && (wget --no-check-certificate -q -O /tmp/enigma2-display-skins.ipk https://raw.githubusercontent.com/emilnabil/download-plugins/main/enigma2-display-skins.ipk || curl -fsSLk -o /tmp/enigma2-display-skins.ipk https://raw.githubusercontent.com/emilnabil/download-plugins/main/enigma2-display-skins.ipk) && opkg install --force-overwrite /tmp/enigma2-display-skins.ipk && rm -f /tmp/enigma2-display-skins.ipk",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/display/-/raw/main/lcdskin/display-oe-a-lcdskin-1.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "skyblue-football-events",
        "name": "Sky Blue Football Events (FootScores)",
        "developer": "ElieSat (إيلي سات)",
        "category": "sports_media",
        "family": "",
        "family_title": "",
        "version": "2.5",
        "size": "2.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Sky Blue Football Events (FootScores) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/footscores/footscores.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/footscores/footscores.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "skybluestore-elfatlawi",
        "name": "Sky Blue Store (محمد الفتلاوي)",
        "developer": "Mohamed Elfatlawi (محمد الفتلاوي)",
        "category": "panels",
        "family": "",
        "family_title": "",
        "version": "0.9.10",
        "size": "25.5 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openatv","openpli","openbh","egami","pure2","openspa","openvix"],
        "description": "Sky Blue Store (محمد الفتلاوي) by Mohamed Elfatlawi (محمد الفتلاوي) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/tarek1902/SkyBlueStore/main/install-skybluestore.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/tarek1902/SkyBlueStore/main/install-skybluestore.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "skyblue-subtitle-e2",
        "name": "Sky Blue Subtitle E2 (Hybrid AI & Online Subtitles)",
        "developer": "Madhouse & DreamSat",
        "category": "epg_subtitles",
        "family": "",
        "family_title": "",
        "version": "1.0",
        "size": "1.6 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Sky Blue Subtitle E2 (Hybrid AI & Online Subtitles) by Madhouse & DreamSat — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/aisubtitle-hybrid/aisubtitle-hybrid.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/aisubtitle-hybrid/aisubtitle-hybrid.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "skyblue-boxtools",
        "name": "SkyBlue — BoxTools & System Optimizer",
        "developer": "Madhouse & DreamSat",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "850 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "SkyBlue — BoxTools & System Optimizer by Madhouse & DreamSat — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/boxtools/boxtools.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/boxtools/boxtools.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "skyblue-smartaddons",
        "name": "SkyBlue — SmartAddons & Plugins Hub",
        "developer": "Madhouse & DreamSat",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "1.2 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "SkyBlue — SmartAddons & Plugins Hub by Madhouse & DreamSat — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/smartaddonspanel/smartaddonspanel.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/smartaddonspanel/smartaddonspanel.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "skyblue-tvaddon",
        "name": "SkyBlue — TVAddon & Stream Suite",
        "developer": "Madhouse & DreamSat",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "1.5 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "SkyBlue — TVAddon & Stream Suite by Madhouse & DreamSat — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/tvaddon/tvaddon.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/tvaddon/tvaddon.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "skyblue-tvmanager",
        "name": "SkyBlue — TVManager & Softcam Control",
        "developer": "Madhouse & DreamSat",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "980 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "SkyBlue — TVManager & Softcam Control by Madhouse & DreamSat — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/tvmanager/tvmanager.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/tvmanager/tvmanager.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "skyblue-player",
        "name": "SkyBlue Player (IPTV & VOD Media Player)",
        "developer": "Madhouse & DreamSat",
        "category": "iptv",
        "family": "",
        "family_title": "",
        "version": "2.5",
        "size": "1.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "SkyBlue Player (IPTV & VOD Media Player) by Madhouse & DreamSat — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/zouplayer/zouplayer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/zouplayer/zouplayer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "skyblue-blindscan",
        "name": "SkyBlue Scan (SkyBlueBlindScan & Feed Finder)",
        "developer": "Madhouse & DreamSat",
        "category": "system_tools",
        "family": "",
        "family_title": "",
        "version": "2.6",
        "size": "1.5 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "SkyBlue Scan (SkyBlueBlindScan & Feed Finder) by Madhouse & DreamSat — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "opkg update >/dev/null 2>&1 || true; opkg install --force-overwrite enigma2-plugin-systemplugins-blindscan >/dev/null 2>&1 || true; (wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/feedsfinder/feedsfinder.sh -O - | /bin/sh) || true; SB=\"/usr/lib/enigma2/python/Plugins/Extensions/SkyBlueBlindScan\"; mkdir -p \"$SB\"; touch \"$SB/__init__.py\"; printf \"%s\\n\" \"from Plugins.Plugin import PluginDescriptor\" \"from Screens.MessageBox import MessageBox\" \"def _open_bs(session, **kwargs):\" \"    for mod, cls in ((\\\"Plugins.SystemPlugins.Blindscan.plugin\\\", \\\"Blindscan\\\"), (\\\"Plugins.Extensions.FeedsFinder.plugin\\\", \\\"FeedsFinder\\\")):\" \"        try:\" \"            m = __import__(mod, fromlist=[cls])\" \"            session.open(getattr(m, cls))\" \"            return\" \"        except Exception:\" \"            pass\" \"    session.open(MessageBox, \\\"SkyBlueBlindScan: Blindscan tuner module not loaded for this tuner.\\\", MessageBox.TYPE_INFO, timeout=5)\" \"def Plugins(**kwargs):\" \"    return [PluginDescriptor(name=\\\"SkyBlueBlindScan\\\", description=\\\"SkyBlue BlindScan & Sat Feed Finder\\\", where=[PluginDescriptor.WHERE_PLUGINMENU, PluginDescriptor.WHERE_EXTENSIONSMENU], fnc=_open_bs)]\" > \"$SB/plugin.py\"; echo \"[mizou1984] SkyBlueBlindScan installed cleanly!\"",
        "cmd_dpkg": "apt-get update >/dev/null 2>&1 || true; apt-get install -y enigma2-plugin-systemplugins-blindscan >/dev/null 2>&1 || true; (wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/feedsfinder/feedsfinder.sh -O - | /bin/sh) || true; SB=\"/usr/lib/enigma2/python/Plugins/Extensions/SkyBlueBlindScan\"; mkdir -p \"$SB\"; touch \"$SB/__init__.py\"; printf \"%s\\n\" \"from Plugins.Plugin import PluginDescriptor\" \"from Screens.MessageBox import MessageBox\" \"def _open_bs(session, **kwargs):\" \"    for mod, cls in ((\\\"Plugins.SystemPlugins.Blindscan.plugin\\\", \\\"Blindscan\\\"), (\\\"Plugins.Extensions.FeedsFinder.plugin\\\", \\\"FeedsFinder\\\")):\" \"        try:\" \"            m = __import__(mod, fromlist=[cls])\" \"            session.open(getattr(m, cls))\" \"            return\" \"        except Exception:\" \"            pass\" \"    session.open(MessageBox, \\\"SkyBlueBlindScan: Blindscan tuner module not loaded for this tuner.\\\", MessageBox.TYPE_INFO, timeout=5)\" \"def Plugins(**kwargs):\" \"    return [PluginDescriptor(name=\\\"SkyBlueBlindScan\\\", description=\\\"SkyBlue BlindScan & Sat Feed Finder\\\", where=[PluginDescriptor.WHERE_PLUGINMENU, PluginDescriptor.WHERE_EXTENSIONSMENU], fnc=_open_bs)]\" > \"$SB/plugin.py\"; echo \"[mizou1984] SkyBlueBlindScan installed cleanly!\"",
        "restart": True,
    },
    {
        "id": "skyblue-auto-picons",
        "name": "SkyBlue Smart Auto-Picon Studio (By Receiver Satellites)",
        "developer": "Chocholousek & oottppxx",
        "category": "picons_feeds",
        "family": "",
        "family_title": "",
        "version": "6.2.0",
        "size": "Auto-Matched",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "SkyBlue Smart Auto-Picon Studio (By Receiver Satellites) by Chocholousek & oottppxx — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "echo \"[mizou1984] Open SkyBlue Auto-Picon Studio directly inside Picons or Skins section on your receiver!\"",
        "cmd_dpkg": "echo \"[mizou1984] Open SkyBlue Auto-Picon Studio directly inside Picons or Skins section on your receiver!\"",
        "restart": False,
    },
    {
        "id": "slyk-1080-r19",
        "name": "Slyk 1080 R19",
        "developer": "KiddaC",
        "category": "skins",
        "family": "slyk-1080",
        "family_title": "Slyk 1080 Skins (R19 / Q / Onyx)",
        "version": "Latest",
        "size": "4.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openatv","openbh","openvix","egami","pure2","openspa","openpli"],
        "description": "Slyk 1080 R19 by KiddaC — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/slyk-q-1080/slyk-q-1080.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/slyk-q-1080/slyk-q-1080.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "slyk-onyx-1080",
        "name": "Slyk Onyx 1080",
        "developer": "KiddaC",
        "category": "skins",
        "family": "slyk-1080",
        "family_title": "Slyk 1080 Skins (R19 / Q / Onyx)",
        "version": "Latest",
        "size": "4.8 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openatv","openbh","openvix","egami","pure2","openspa","openpli"],
        "description": "Slyk Onyx 1080 by KiddaC — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://github.com/kiddac/Slyk_Onyx_1080/archive/refs/heads/master.tar.gz -O /tmp/slyk_onyx.tar.gz && tar -xzf /tmp/slyk_onyx.tar.gz -C /tmp && cp -rf /tmp/Slyk_Onyx_1080-master/Slyk_Onyx_1080/usr/* /usr/ && rm -rf /tmp/slyk_onyx.tar.gz /tmp/Slyk_Onyx_1080-master",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://github.com/kiddac/Slyk_Onyx_1080/archive/refs/heads/master.tar.gz -O /tmp/slyk_onyx.tar.gz && tar -xzf /tmp/slyk_onyx.tar.gz -C /tmp && cp -rf /tmp/Slyk_Onyx_1080-master/Slyk_Onyx_1080/usr/* /usr/ && rm -rf /tmp/slyk_onyx.tar.gz /tmp/Slyk_Onyx_1080-master",
        "restart": True,
    },
    {
        "id": "slyk-q-1080",
        "name": "Slyk Q 1080 (SkyQ)",
        "developer": "KiddaC",
        "category": "skins",
        "family": "slyk-1080",
        "family_title": "Slyk 1080 Skins (R19 / Q / Onyx)",
        "version": "Latest",
        "size": "5.2 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openatv","openbh","openvix","egami","pure2","openspa","openpli"],
        "description": "Slyk Q 1080 (SkyQ) by KiddaC — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/slyk-q-1080/slyk-q-1080.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/slyk-q-1080/slyk-q-1080.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "bootlogo-smart",
        "name": "Smart Minimal 4K Bootlogos",
        "developer": "ElieSat (إيلي سات)",
        "category": "bootlogos",
        "family": "bootlogo-4k-packs",
        "family_title": "4K Bootlogo Packs (باقات الشعارات)",
        "version": "1.0",
        "size": "3.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Smart Minimal 4K Bootlogos by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/display/-/raw/main/smart/bootlogos-smart.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/display/-/raw/main/smart/bootlogos-smart.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "softcam-key-updater",
        "name": "SoftCam.Key Auto Updater (MOHAMED_OS Universal)",
        "developer": "MOHAMED_OS",
        "category": "softcams",
        "family": "softcam-key",
        "family_title": "SoftCam.Key Updater (All Editions)",
        "version": "Latest",
        "size": "0.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "SoftCam.Key Auto Updater (MOHAMED_OS Universal) by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/softcam-key/Cam-softcam.key-mohamed_os.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/softcam-key/Cam-softcam.key-mohamed_os.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "sub-extractor-lite",
        "name": "SubExtractorLite v2.5.1 (DVB & Media Sub Extractor)",
        "developer": "Arian7s",
        "category": "epg_subtitles",
        "family": "",
        "family_title": "",
        "version": "2.5.1",
        "size": "1.3 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "SubExtractorLite v2.5.1 (DVB & Media Sub Extractor) by Arian7s — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Arian7s/SubExtractorLite/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Arian7s/SubExtractorLite/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "subssupport",
        "name": "Subssupport (MOHAMED_OS Mod)",
        "developer": "MOHAMED_OS",
        "category": "epg_subtitles",
        "family": "subssupport",
        "family_title": "SubSupport (All Editions)",
        "version": "Latest",
        "size": "1.6 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Subssupport (MOHAMED_OS Mod) by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/subssupport/subssupport.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/subssupport/subssupport.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "subsupport-hub",
        "name": "SubSupport",
        "developer": "ElieSat (إيلي سات)",
        "category": "epg_subtitles",
        "family": "subssupport",
        "family_title": "SubSupport (All Editions)",
        "version": "1.7.0",
        "size": "1.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "SubSupport by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/subssupport/subssupport.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/subssupport/subssupport.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "subsupport-pro",
        "name": "SubSupport Pro",
        "developer": "Lululla (Linuxsat)",
        "category": "epg_subtitles",
        "family": "subssupport",
        "family_title": "SubSupport (All Editions)",
        "version": "2.4.0",
        "size": "2.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "SubSupport Pro by Lululla (Linuxsat) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/popking159/SubsSupportPro/main/myinstaller.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/popking159/SubsSupportPro/main/myinstaller.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "supcam-ncam-mohamed",
        "name": "SupCam + NCam Universal (MOHAMED_OS)",
        "developer": "MOHAMED_OS",
        "category": "softcams",
        "family": "supcam",
        "family_title": "SupCam (All Versions)",
        "version": "Latest",
        "size": "2.0 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "SupCam + NCam Universal (MOHAMED_OS) by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/supcam-ncam.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/supcam-ncam.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "supcam-oscam-11725",
        "name": "SupCam + OSCam 11725-r798 (Emil IPK)",
        "developer": "Emil Nabil (Emil237)",
        "category": "softcams",
        "family": "supcam",
        "family_title": "SupCam (All Versions)",
        "version": "11725-r798",
        "size": "1.9 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "SupCam + OSCam 11725-r798 (Emil IPK) by Emil Nabil (Emil237) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "rm -f /tmp/supcam.ipk && wget -q \"--no-check-certificate\" -O /tmp/supcam.ipk https://raw.githubusercontent.com/emil237/Cam_Emulator/main/enigma2-plugin-softcams-supcam-oscam_11725-emu-r798_all.ipk && opkg install --force-overwrite --force-reinstall /tmp/supcam.ipk && rm -f /tmp/supcam.ipk",
        "cmd_dpkg": "rm -f /tmp/supcam.deb && wget -q \"--no-check-certificate\" -O /tmp/supcam.deb https://raw.githubusercontent.com/emil237/Cam_Emulator/main/enigma2-plugin-softcams-supcam-oscam_11725-emu-r798_all.deb && dpkg -i --force-overwrite /tmp/supcam.deb && apt-get -f install -y && rm -f /tmp/supcam.deb",
        "restart": False,
    },
    {
        "id": "supcam-oscam-11991",
        "name": "SupCam + OSCam 11991-r802 (Ham-ahmed)",
        "developer": "Hamdy Ahmed (Ham-ahmed)",
        "category": "softcams",
        "family": "supcam",
        "family_title": "SupCam (All Versions)",
        "version": "11991-r802",
        "size": "2.1 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "SupCam + OSCam 11991-r802 (Ham-ahmed) by Hamdy Ahmed (Ham-ahmed) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ham-ahmed/2711/main/supcam--oscam_11991-r802.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ham-ahmed/2711/main/supcam--oscam_11991-r802.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "image-teamblue",
        "name": "TeamBlue 7.6 (GigaBlue Official Live)",
        "developer": "HD Satelit & PKTeam zukonMOD",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "7.6-Live",
        "size": "Live Mirror",
        "py": ["py3"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "TeamBlue 7.6 (GigaBlue Official Live) by HD Satelit & PKTeam zukonMOD — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "echo \"[mizou1984] Browse TeamBlue 7.6 directly inside mizou1984 Store -> Images\"",
        "cmd_dpkg": "echo \"[mizou1984] Browse TeamBlue 7.6 directly inside mizou1984 Store -> Images\"",
        "restart": False,
    },
    {
        "id": "theweather",
        "name": "TheWeather",
        "developer": "ElieSat (إيلي سات)",
        "category": "plugins_hub",
        "family": "weather",
        "family_title": "Weather Plugins (جميع إضافات الطقس)",
        "version": "5.5",
        "size": "1.4 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "TheWeather by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/theweather/theweather.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/theweather/theweather.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "tivimate-e2",
        "name": "TiviMateE2 Player v1.0.50",
        "developer": "Opesboy (TiviMateE2 & OwnerPlugins)",
        "category": "iptv",
        "family": "",
        "family_title": "",
        "version": "1.0.50",
        "size": "2.8 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "TiviMateE2 Player v1.0.50 by Opesboy (TiviMateE2 & OwnerPlugins) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/opesboy/TiviMateE2/main/install.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/opesboy/TiviMateE2/main/install.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "tmdb-info",
        "name": "TMDB Movie Info",
        "developer": "Lululla (Linuxsat)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "1.4",
        "size": "620 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "TMDB Movie Info by Lululla (Linuxsat) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "opkg install enigma2-plugin-extensions-tmdb",
        "cmd_dpkg": "apt-get install -y enigma2-plugin-extensions-tmdb",
        "restart": True,
    },
    {
        "id": "translate-ai",
        "name": "Translate AI",
        "developer": "ElieSat (إيلي سات)",
        "category": "epg_subtitles",
        "family": "",
        "family_title": "",
        "version": "2.6.0",
        "size": "1.5 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Translate AI by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/translateai/translateai.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/translateai/translateai.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "tsmedia-e2",
        "name": "TSmedia Media Center (All Images)",
        "developer": "Emil Nabil (Emil237)",
        "category": "sports_media",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "6.9 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "TSmedia Media Center (All Images) by Emil Nabil (Emil237) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "rm -f /tmp/tsmedia_all.ipk && (wget -q \"--no-check-certificate\" -O /tmp/tsmedia_all.ipk https://raw.githubusercontent.com/emil237/plugins/main/tsmedia_all.ipk || curl -fsSLk -o /tmp/tsmedia_all.ipk https://raw.githubusercontent.com/emil237/plugins/main/tsmedia_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/tsmedia_all.ipk && rm -f /tmp/tsmedia_all.ipk",
        "cmd_dpkg": "rm -rf /tmp/tsmedia_unpack && mkdir -p /tmp/tsmedia_unpack && (wget -q \"--no-check-certificate\" -O /tmp/tsmedia_unpack/p.ipk https://raw.githubusercontent.com/emil237/plugins/main/tsmedia_all.ipk || curl -fsSLk -o /tmp/tsmedia_unpack/p.ipk https://raw.githubusercontent.com/emil237/plugins/main/tsmedia_all.ipk) && (cd /tmp/tsmedia_unpack && ar -x p.ipk && tar -xf data.tar.* -C /) && rm -rf /tmp/tsmedia_unpack",
        "restart": True,
    },
    {
        "id": "tunisiasat-panel",
        "name": "TunisiaSat Panel (TSpanel)",
        "developer": "TunisiaSat & SatVenus Team",
        "category": "panels",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "2.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "TunisiaSat Panel (TSpanel) by TunisiaSat & SatVenus Team — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/pluginspanel/pluginspanel.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/pluginspanel/pluginspanel.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "tv-garden",
        "name": "TV Garden v3.0 (World Live TV)",
        "developer": "Opesboy (TiviMateE2 & OwnerPlugins)",
        "category": "iptv",
        "family": "",
        "family_title": "",
        "version": "3.0",
        "size": "1.3 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "TV Garden v3.0 (World Live TV) by Opesboy (TiviMateE2 & OwnerPlugins) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/OwnerPlugins/TVGarden/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/OwnerPlugins/TVGarden/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "ultracam-ncam-mohamed",
        "name": "UltraCam + NCam Universal (MOHAMED_OS)",
        "developer": "MOHAMED_OS",
        "category": "softcams",
        "family": "ultracam",
        "family_title": "UltraCam (All Versions)",
        "version": "Latest",
        "size": "2.0 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "UltraCam + NCam Universal (MOHAMED_OS) by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ultracam-ncam.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ultracam-ncam.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "ultracam-oscam-11991",
        "name": "UltraCam + OSCam 11991-r802 (Ham-ahmed)",
        "developer": "Hamdy Ahmed (Ham-ahmed)",
        "category": "softcams",
        "family": "ultracam",
        "family_title": "UltraCam (All Versions)",
        "version": "11991-r802",
        "size": "2.1 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "UltraCam + OSCam 11991-r802 (Ham-ahmed) by Hamdy Ahmed (Ham-ahmed) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ham-ahmed/2711/main/ultracam--oscam_11991-r802.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ham-ahmed/2711/main/ultracam--oscam_11991-r802.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "ultracam",
        "name": "UltraCam Universal (MOHAMED_OS / ElieSat)",
        "developer": "MOHAMED_OS",
        "category": "softcams",
        "family": "ultracam",
        "family_title": "UltraCam (All Versions)",
        "version": "1.0-11950",
        "size": "1.8 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "UltraCam Universal (MOHAMED_OS / ElieSat) by MOHAMED_OS — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ultracam.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ultracam.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "ultracam-classic-ipk",
        "name": "UltraCam v1.0 Official Package (IPK/DEB)",
        "developer": "Emil Nabil (Emil237)",
        "category": "softcams",
        "family": "ultracam",
        "family_title": "UltraCam (All Versions)",
        "version": "1.0",
        "size": "1.7 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "UltraCam v1.0 Official Package (IPK/DEB) by Emil Nabil (Emil237) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "rm -f /tmp/ultracam.ipk && wget -q \"--no-check-certificate\" -O /tmp/ultracam.ipk https://raw.githubusercontent.com/emil237/Cam_Emulator/main/enigma2-plugin-softcams-ultracam_1.0_all.ipk && opkg install --force-overwrite --force-reinstall /tmp/ultracam.ipk && rm -f /tmp/ultracam.ipk",
        "cmd_dpkg": "rm -f /tmp/ultracam.deb && wget -q \"--no-check-certificate\" -O /tmp/ultracam.deb https://raw.githubusercontent.com/emil237/Cam_Emulator/main/enigma2-plugin-softcams-ultracam_1.0_all.deb && dpkg -i --force-overwrite /tmp/ultracam.deb && apt-get -f install -y && rm -f /tmp/ultracam.deb",
        "restart": False,
    },
    {
        "id": "ultra-stalker",
        "name": "UltraStalker v9.2.2 (Advanced Stalker & VOD Player)",
        "developer": "Hamdy Ahmed (Ham-ahmed)",
        "category": "iptv",
        "family": "",
        "family_title": "",
        "version": "9.2.2",
        "size": "2.4 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "UltraStalker v9.2.2 (Advanced Stalker & VOD Player) by Hamdy Ahmed (Ham-ahmed) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/k3bora/9.2.2/install.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/k3bora/9.2.2/install.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "vavoo-live",
        "name": "Vavoo Stream Live",
        "developer": "Lululla (Linuxsat)",
        "category": "iptv",
        "family": "",
        "family_title": "",
        "version": "1.91",
        "size": "820 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Vavoo Stream Live by Lululla (Linuxsat) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Belfagor2005/vavoo/main/installer.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/Belfagor2005/vavoo/main/installer.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "channels-vhannibal-autosetting",
        "name": "Vhannibal Autosetting Plugin",
        "developer": "Morpheus883 & Vhannibal",
        "category": "channels",
        "family": "vhannibal-settings",
        "family_title": "Vhannibal Settings & Autosetting",
        "version": "2.9",
        "size": "680 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Vhannibal Autosetting Plugin by Morpheus883 & Vhannibal — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/vhannibal-settings-motor/vhannibal-settings-motor.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/vhannibal-settings-motor/vhannibal-settings-motor.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "channels-vhannibal-motor",
        "name": "Vhannibal Settings (Italian Motor & Dual)",
        "developer": "Morpheus883 & Vhannibal",
        "category": "channels",
        "family": "vhannibal-settings",
        "family_title": "Vhannibal Settings & Autosetting",
        "version": "Latest",
        "size": "1.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Vhannibal Settings (Italian Motor & Dual) by Morpheus883 & Vhannibal — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/settings/-/raw/main/vhannibal/vhannibal-motor.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/settings/-/raw/main/vhannibal/vhannibal-motor.sh -O - | /bin/sh",
        "restart": False,
    },
    {
        "id": "visualweather",
        "name": "VisualWeather",
        "developer": "ElieSat (إيلي سات)",
        "category": "plugins_hub",
        "family": "weather",
        "family_title": "Weather Plugins (جميع إضافات الطقس)",
        "version": "1.12",
        "size": "1.3 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "VisualWeather by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/visualweather/visualweather.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/visualweather/visualweather.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "image-vti",
        "name": "VTi Image (Vu+ Team 15.0.02 Official)",
        "developer": "fairbird (رائد)",
        "category": "images",
        "family": "",
        "family_title": "",
        "version": "15.0.02",
        "size": "Vu+ Official",
        "py": ["py2","py3"],
        "arch": ["all","arm","mips"],
        "images": "all",
        "description": "VTi Image (Vu+ Team 15.0.02 Official) by fairbird (رائد) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); echo \"[mizou1984] VTi 15.0.02 (Vu+ Exclusive) | Box: $BOX\"; echo \"Official Portal: https://www.vuplus-support.org/wbb4/vtisoftware/\"",
        "cmd_dpkg": "echo \"[mizou1984] VTi Official Portal: https://www.vuplus-support.org/wbb4/vtisoftware/\"",
        "restart": False,
    },
    {
        "id": "weatherplugin",
        "name": "WeatherPlugin (Classic)",
        "developer": "ElieSat (إيلي سات)",
        "category": "plugins_hub",
        "family": "weather",
        "family_title": "Weather Plugins (جميع إضافات الطقس)",
        "version": "2.4",
        "size": "480 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "WeatherPlugin (Classic) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/weatherplugin/weatherplugin.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/weatherplugin/weatherplugin.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "wireguard-vpn",
        "name": "WireGuard VPN",
        "developer": "Madhouse & DreamSat",
        "category": "system_tools",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "1.3 MB",
        "py": ["py3","py2"],
        "arch": ["arm","aarch64","mips"],
        "images": "all",
        "description": "WireGuard VPN by Madhouse & DreamSat — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/wireguard-vpn/wireguard-vpn.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/wireguard-vpn/wireguard-vpn.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "xcplugin-iptv",
        "name": "XCplugin IPTV (XCPlugin Forever)",
        "developer": "Lululla (Linuxsat)",
        "category": "iptv",
        "family": "",
        "family_title": "",
        "version": "5.2",
        "size": "2.1 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "XCplugin IPTV (XCPlugin Forever) by Lululla (Linuxsat) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/xcplugin-forever/xcplugin-forever.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/xcplugin-forever/xcplugin-forever.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "xklass",
        "name": "XKlass",
        "developer": "KiddaC",
        "category": "iptv",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "2.9 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openatv","openpli","openbh","egami","pure2","openspa","openvix","satdreamgr"],
        "description": "XKlass by KiddaC — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/xklass/xklass.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/xklass/xklass.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "xstreamity",
        "name": "XStreamity",
        "developer": "KiddaC",
        "category": "iptv",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "3.2 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "XStreamity by KiddaC — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/xstreamity/xstreamity.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/xstreamity/xstreamity.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "xtraevent-mnasr",
        "name": "XtraEvent Mod (by M.Nasr)",
        "developer": "Lululla (Linuxsat)",
        "category": "plugins_hub",
        "family": "xtraevent",
        "family_title": "XtraEvent (All Versions)",
        "version": "Mod Latest",
        "size": "1.9 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "XtraEvent Mod (by M.Nasr) by Lululla (Linuxsat) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://github.com/popking159/xtraeventplugin/raw/main/xtraevent-install.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://github.com/popking159/xtraeventplugin/raw/main/xtraevent-install.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "xtraevent",
        "name": "XtraEvent v4.2 (Classic Py2/Py3)",
        "developer": "ElieSat (إيلي سات)",
        "category": "plugins_hub",
        "family": "xtraevent",
        "family_title": "XtraEvent (All Versions)",
        "version": "4.2",
        "size": "1.5 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "XtraEvent v4.2 (Classic Py2/Py3) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-4.2.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-4.2.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "xtraevent-4-6",
        "name": "XtraEvent v4.6 (Py2/Py3)",
        "developer": "ElieSat (إيلي سات)",
        "category": "plugins_hub",
        "family": "xtraevent",
        "family_title": "XtraEvent (All Versions)",
        "version": "4.6",
        "size": "1.3 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "XtraEvent v4.6 (Py2/Py3) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://github.com/emil237/download-plugins/raw/main/Xtraevent-v4.6.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://github.com/emil237/download-plugins/raw/main/Xtraevent-v4.6.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "xtraevent-5-3",
        "name": "XtraEvent v5.3 (Light Edition)",
        "developer": "ElieSat (إيلي سات)",
        "category": "plugins_hub",
        "family": "xtraevent",
        "family_title": "XtraEvent (All Versions)",
        "version": "5.3",
        "size": "1.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "XtraEvent v5.3 (Light Edition) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-5.3.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-5.3.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "xtraevent-6-6",
        "name": "XtraEvent v6.6 (Stable)",
        "developer": "ElieSat (إيلي سات)",
        "category": "plugins_hub",
        "family": "xtraevent",
        "family_title": "XtraEvent (All Versions)",
        "version": "6.6",
        "size": "1.6 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "XtraEvent v6.6 (Stable) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-6.6.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-6.6.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "xtraevent-6-7",
        "name": "XtraEvent v6.7 (ElieSat Edition)",
        "developer": "ElieSat (إيلي سات)",
        "category": "plugins_hub",
        "family": "xtraevent",
        "family_title": "XtraEvent (All Versions)",
        "version": "6.7",
        "size": "1.7 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "XtraEvent v6.7 (ElieSat Edition) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-6.7.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-6.7.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "xtraevent-6-840",
        "name": "XtraEvent v6.840 (Python 3 Mod)",
        "developer": "ElieSat (إيلي سات)",
        "category": "plugins_hub",
        "family": "xtraevent",
        "family_title": "XtraEvent (All Versions)",
        "version": "6.840",
        "size": "1.8 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "XtraEvent v6.840 (Python 3 Mod) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://github.com/emilnabil/download-plugins/raw/refs/heads/main/xtraevent/xtraevent-6.840.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://github.com/emilnabil/download-plugins/raw/refs/heads/main/xtraevent/xtraevent-6.840.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "xtraevent-6-890",
        "name": "XtraEvent v6.890 (All-Python Latest)",
        "developer": "ElieSat (إيلي سات)",
        "category": "plugins_hub",
        "family": "xtraevent",
        "family_title": "XtraEvent (All Versions)",
        "version": "6.890",
        "size": "1.9 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "XtraEvent v6.890 (All-Python Latest) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://github.com/emilnabil/download-plugins/raw/refs/heads/main/xtraevent-6.890.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://github.com/emilnabil/download-plugins/raw/refs/heads/main/xtraevent-6.890.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "youchie-pli-fhd",
        "name": "Youchie-PLI-FHD Skin",
        "developer": "Madhouse & DreamSat",
        "category": "skins",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "6.2 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openatv","openpli","openbh","egami","pure2","openspa","openvix","satdreamgr"],
        "description": "Youchie-PLI-FHD Skin by Madhouse & DreamSat — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/youchie-pli-fhd/youchie-pli-fhd.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/all/youchie-pli-fhd/youchie-pli-fhd.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "youtube-e2",
        "name": "YouTube-E2 (Taapat Mod)",
        "developer": "fairbird (رائد)",
        "category": "sports_media",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "680 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "YouTube-E2 (Taapat Mod) by fairbird (رائد) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/youtube/youtube.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/youtube/youtube.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "youvix-px-fhd",
        "name": "YouViX PX FHD (Hamdy Mod)",
        "developer": "Hamdy Ahmed (Ham-ahmed)",
        "category": "skins",
        "family": "youvix-fhd",
        "family_title": "YouViX FHD (PX & XE)",
        "version": "1.0",
        "size": "6.8 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openvix","openatv","openbh"],
        "description": "YouViX PX FHD (Hamdy Mod) by Hamdy Ahmed (Ham-ahmed) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/openvix/youvix-px-mod-hamdy.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/openvix/youvix-px-mod-hamdy.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "youvix-xe-fhd",
        "name": "YouViX XE FHD (Hamdy Mod)",
        "developer": "Hamdy Ahmed (Ham-ahmed)",
        "category": "skins",
        "family": "youvix-fhd",
        "family_title": "YouViX FHD (PX & XE)",
        "version": "1.0",
        "size": "6.9 MB",
        "py": ["py3"],
        "arch": ["all","arm","aarch64","mips"],
        "images": ["openvix","openatv","openbh"],
        "description": "YouViX XE FHD (Hamdy Mod) by Hamdy Ahmed (Ham-ahmed) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/openvix/youvix-xe-mod-hamdy.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/skins/-/raw/main/openvix/youvix-xe-mod-hamdy.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "zoom-freeserver",
        "name": "Zoom FreeServer (CFG Zoom Final)",
        "developer": "ElieSat (إيلي سات)",
        "category": "softcams",
        "family": "zoom-freeserver",
        "family_title": "Zoom FreeServer (All Versions)",
        "version": "1.1.2",
        "size": "1.4 MB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "Zoom FreeServer (CFG Zoom Final) by ElieSat (إيلي سات) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/zoom/zoom.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://gitlab.com/eliesat/extensions/-/raw/main/zoom/zoom.sh -O - | /bin/sh",
        "restart": True,
    },
    {
        "id": "azkar-almuslim",
        "name": "إذكار المسلم (Azkar AlMuslim)",
        "developer": "Emil Nabil (Emil237)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "1.1",
        "size": "920 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "إذكار المسلم (Azkar AlMuslim) by Emil Nabil (Emil237) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "rm -f /tmp/azkar.tar.gz && (wget -q \"--no-check-certificate\" -O /tmp/azkar.tar.gz https://raw.githubusercontent.com/emil237/plugins/main/azkar-almuslim_v1.1_all_by_bahaa.tar.gz || curl -fsSLk -o /tmp/azkar.tar.gz https://raw.githubusercontent.com/emil237/plugins/main/azkar-almuslim_v1.1_all_by_bahaa.tar.gz) && tar -xzf /tmp/azkar.tar.gz -C / && rm -f /tmp/azkar.tar.gz",
        "cmd_dpkg": "rm -f /tmp/azkar.tar.gz && (wget -q \"--no-check-certificate\" -O /tmp/azkar.tar.gz https://raw.githubusercontent.com/emil237/plugins/main/azkar-almuslim_v1.1_all_by_bahaa.tar.gz || curl -fsSLk -o /tmp/azkar.tar.gz https://raw.githubusercontent.com/emil237/plugins/main/azkar-almuslim_v1.1_all_by_bahaa.tar.gz) && tar -xzf /tmp/azkar.tar.gz -C / && rm -f /tmp/azkar.tar.gz",
        "restart": True,
    },
    {
        "id": "hisn-almuslim",
        "name": "حصن المسلم (Hisn AlMuslim)",
        "developer": "Emil Nabil (Emil237)",
        "category": "plugins_hub",
        "family": "",
        "family_title": "",
        "version": "Latest",
        "size": "780 KB",
        "py": ["py3","py2"],
        "arch": ["all","arm","aarch64","mips"],
        "images": "all",
        "description": "حصن المسلم (Hisn AlMuslim) by Emil Nabil (Emil237) — Latest build pulled directly from official developer source with automatic updates.",
        "cmd_opkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emilnabil/download-plugins/main/hisnmuslim/hisnmuslim.sh -O - | /bin/sh",
        "cmd_dpkg": "wget -q \"--no-check-certificate\" https://raw.githubusercontent.com/emilnabil/download-plugins/main/hisnmuslim/hisnmuslim.sh -O - | /bin/sh",
        "restart": True,
    },
]


def to_e2_str(val):
    if sys.version_info[0] < 3:
        try:
            if isinstance(val, unicode):
                return val.encode("utf-8", "ignore")
        except Exception:
            pass
    return str(val)


def load_panel_settings():
    data = {
        "lang": DEFAULT_LANG,
        "theme": DEFAULT_THEME,
        "layout": DEFAULT_LAYOUT,
    }
    try:
        if os.path.exists(SETTINGS_FILE):
            with open(SETTINGS_FILE, "r") as f:
                raw = json.load(f)
            if isinstance(raw, dict):
                lang = to_e2_str(raw.get("lang", DEFAULT_LANG))
                theme = to_e2_str(raw.get("theme", DEFAULT_THEME))
                layout = to_e2_str(raw.get("layout", DEFAULT_LAYOUT))
                if lang in TRANSLATIONS:
                    data["lang"] = lang
                if theme in PANEL_THEMES:
                    data["theme"] = theme
                if layout in [x[0] for x in PANEL_LAYOUTS]:
                    data["layout"] = layout
    except Exception:
        pass
    return data


def save_panel_settings(lang, theme, layout):
    try:
        if not os.path.isdir(STATE_DIR):
            os.makedirs(STATE_DIR)
        payload = {"lang": lang, "theme": theme, "layout": layout}
        with open(SETTINGS_FILE, "w") as f:
            json.dump(payload, f)
    except Exception:
        pass


def tr_text(lang, key):
    pack = TRANSLATIONS.get(lang) or TRANSLATIONS["en"]
    return pack.get(key, TRANSLATIONS["en"].get(key, key))


def get_lang_name(lang_id):
    for lid, lname in PANEL_LANGUAGES:
        if lid == lang_id:
            return lname
    return "English"


def get_layout_name(layout_id):
    for lid, lname in PANEL_LAYOUTS:
        if lid == layout_id:
            return lname
    return "Classic Split"


def build_skin(theme_id, layout_id, desktop_width):
    t = PANEL_THEMES.get(theme_id, PANEL_THEMES["midnight_cyan"])
    bg = t["bg"]
    bar = t["bar"]
    panel = t["panel"]
    border = t["border"]
    accent = t["accent"]
    accent_l = t["accent_light"]
    txt = t["text"]
    muted = t["muted"]

    if desktop_width >= 1920:
        if layout_id == "fhd_grid_tv":
            cards = []
            for idx in range(9):
                col = idx % 3
                row = idx // 3
                cx = 672 + (col * 404)
                cy = 204 + (row * 252)
                cards.append(
                    '            <eLabel position="%d,%d" size="382,232" backgroundColor="%%(border)s" zPosition="3" />\n'
                    '            <widget name="grid_sel_%d" position="%d,%d" size="382,232" backgroundColor="%%(accent_l)s" zPosition="4" />\n'
                    '            <eLabel position="%d,%d" size="374,224" backgroundColor="%%(panel)s" zPosition="5" />\n'
                    '            <eLabel position="%d,%d" size="374,5" backgroundColor="%%(accent)s" zPosition="6" />\n'
                    '            <widget name="grid_icon_%d" position="%d,%d" size="96,96" alphatest="blend" scale="1" zPosition="7" />\n'
                    '            <widget name="grid_chk_%d" position="%d,%d" size="234,36" font="Regular;22" halign="right" foregroundColor="#34d399" backgroundColor="%%(panel)s" transparent="1" zPosition="7" />\n'
                    '            <widget name="grid_title_%d" position="%d,%d" size="346,62" font="Regular;25" valign="top" foregroundColor="%%(txt)s" backgroundColor="%%(panel)s" transparent="1" zPosition="7" />\n'
                    '            <widget name="grid_sub_%d" position="%d,%d" size="346,34" font="Regular;19" valign="center" foregroundColor="%%(muted)s" backgroundColor="%%(panel)s" transparent="1" zPosition="7" />'
                    % (
                        cx, cy,
                        idx, cx, cy,
                        cx + 4, cy + 4,
                        cx + 4, cy + 4,
                        idx, cx + 16, cy + 14,
                        idx, cx + 124, cy + 24,
                        idx, cx + 16, cy + 116,
                        idx, cx + 16, cy + 182,
                    )
                )
            grid_xml = "\n".join(cards)
            tpl = """
        <screen name="Mizou1984StoreScreen" position="0,0" size="1920,1080" flags="wfNoBorder" backgroundColor="%(bg)s">
            <eLabel position="0,0" size="1920,1080" backgroundColor="%(bg)s" zPosition="0" />
            <eLabel position="0,0" size="1920,108" backgroundColor="%(bar)s" zPosition="1" />
            <eLabel position="0,0" size="1920,4" backgroundColor="%(accent_l)s" zPosition="2" />
            <eLabel position="0,106" size="1920,2" backgroundColor="%(border)s" zPosition="2" />

            <ePixmap pixmap="/usr/lib/enigma2/python/Plugins/Extensions/Mizou1984Store/plugin.png" position="36,12" size="210,82" alphatest="blend" scale="1" zPosition="3" />
            <widget name="header" position="264,14" size="1180,42" font="Regular;34" foregroundColor="%(txt)s" backgroundColor="%(bar)s" transparent="1" zPosition="3" />
            <widget name="sysinfo" position="264,60" size="1260,34" font="Regular;21" foregroundColor="%(accent_l)s" backgroundColor="%(bar)s" transparent="1" zPosition="3" />
            <widget name="brand" position="1520,28" size="364,44" font="Regular;25" halign="right" foregroundColor="%(txt)s" backgroundColor="%(bar)s" transparent="1" zPosition="3" />

            <!-- Mini-TV Frame (Border Strips Keep Center Video Hole Clear Across All Images) -->
            <eLabel position="36,124" size="590,48" backgroundColor="%(panel)s" zPosition="2" />
            <eLabel position="36,124" size="590,4" backgroundColor="%(accent)s" zPosition="3" />
            <eLabel position="36,124" size="16,344" backgroundColor="%(panel)s" zPosition="2" />
            <eLabel position="610,124" size="16,344" backgroundColor="%(panel)s" zPosition="2" />
            <eLabel position="36,452" size="590,16" backgroundColor="%(panel)s" zPosition="2" />
            <widget name="minitv_title" position="52,134" size="558,30" font="Regular;20" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />
            <widget source="session.VideoPicture" render="Pig" position="52,172" size="558,280" backgroundColor="transparent" zPosition="5" />

            <!-- Left Inspector Card -->
            <eLabel position="36,484" size="590,476" backgroundColor="%(border)s" zPosition="1" />
            <eLabel position="38,486" size="586,472" backgroundColor="%(panel)s" zPosition="2" />
            <eLabel position="38,486" size="586,4" backgroundColor="%(accent)s" zPosition="3" />
            <widget name="detail_kicker" position="56,500" size="550,28" font="Regular;19" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />
            <widget name="detail_title" position="56,532" size="550,64" font="Regular;29" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />
            <widget name="detail_meta" position="56,602" size="550,96" font="Regular;21" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />
            <widget name="detail_desc" position="56,704" size="550,132" font="Regular;21" foregroundColor="%(muted)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />
            <eLabel position="56,844" size="550,1" backgroundColor="%(border)s" zPosition="3" />
            <widget name="detail_status" position="56,852" size="550,66" font="Regular;19" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />
            <widget name="detail_hint" position="56,922" size="550,28" font="Regular;18" foregroundColor="%(muted)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />

            <!-- Right 3x3 Full-HD Icon Grid Workspace -->
            <eLabel position="648,124" size="1236,836" backgroundColor="%(border)s" zPosition="1" />
            <eLabel position="650,126" size="1232,832" backgroundColor="%(bar)s" zPosition="2" />
            <eLabel position="650,126" size="1232,58" backgroundColor="%(panel)s" zPosition="2" />
            <eLabel position="650,184" size="1232,2" backgroundColor="%(accent)s" zPosition="3" />
            <widget name="list_title" position="672,134" size="860,42" font="Regular;26" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />
            <widget name="grid_page" position="1540,134" size="320,42" font="Regular;22" halign="right" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />
""" + grid_xml + """

            <!-- Footer Command Dock -->
            <eLabel position="0,972" size="1920,108" backgroundColor="%(bar)s" zPosition="1" />
            <eLabel position="0,972" size="1920,2" backgroundColor="%(border)s" zPosition="2" />
            <eLabel position="60,992" size="350,6" backgroundColor="#dc2626" zPosition="2" />
            <widget name="key_red" position="60,1004" size="350,52" font="Regular;25" halign="center" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="440,992" size="350,6" backgroundColor="#16a34a" zPosition="2" />
            <widget name="key_green" position="440,1004" size="350,52" font="Regular;25" halign="center" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="820,992" size="350,6" backgroundColor="#d97706" zPosition="2" />
            <widget name="key_yellow" position="820,1004" size="350,52" font="Regular;25" halign="center" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="1200,992" size="320,6" backgroundColor="%(accent)s" zPosition="2" />
            <widget name="key_blue" position="1200,1004" size="320,52" font="Regular;25" halign="center" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="1550,992" size="310,6" backgroundColor="%(accent_l)s" zPosition="2" />
            <widget name="key_menu" position="1550,1004" size="310,52" font="Regular;23" halign="center" valign="center" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" zPosition="3" />
        </screen>
        """
        elif layout_id == "aurora_dock":
            tpl = """
        <screen name="Mizou1984StoreScreen" position="0,0" size="1920,1080" flags="wfNoBorder" backgroundColor="%(bg)s">
            <eLabel position="0,0" size="1920,1080" backgroundColor="%(bg)s" zPosition="0" />

            <!-- Left Vertical Command Rail (Full Height Modern Sidebar) -->
            <eLabel position="0,0" size="456,1080" backgroundColor="%(bar)s" zPosition="1" />
            <eLabel position="0,0" size="456,6" backgroundColor="%(accent_l)s" zPosition="2" />
            <eLabel position="456,0" size="2,1080" backgroundColor="%(border)s" zPosition="2" />

            <!-- Framed Brand Showcase Card -->
            <eLabel position="28,28" size="400,262" backgroundColor="%(border)s" zPosition="2" />
            <eLabel position="30,30" size="396,258" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="30,30" size="396,4" backgroundColor="%(accent)s" zPosition="4" />
            <ePixmap pixmap="/usr/lib/enigma2/python/Plugins/Extensions/Mizou1984Store/plugin.png" position="88,46" size="280,108" alphatest="blend" scale="1" zPosition="5" />
            <widget name="header" position="42,164" size="372,46" font="Regular;30" halign="center" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="5" />
            <eLabel position="78,218" size="300,1" backgroundColor="%(border)s" zPosition="5" />
            <widget name="brand" position="42,228" size="372,44" font="Regular;22" halign="center" valign="center" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="5" />

            <!-- Sidebar Live Edition & Theme Card -->
            <eLabel position="28,312" size="400,168" backgroundColor="%(border)s" zPosition="2" />
            <eLabel position="30,314" size="396,164" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="30,314" size="5,164" backgroundColor="%(accent)s" zPosition="4" />
            <widget name="detail_status" position="48,328" size="364,136" font="Regular;20" valign="center" foregroundColor="%(muted)s" backgroundColor="%(panel)s" transparent="1" zPosition="5" />

            <eLabel position="28,502" size="400,2" backgroundColor="%(border)s" zPosition="2" />

            <!-- Vertical Remote Command Dock (5 Stacked Color Action Bars) -->
            <eLabel position="28,528" size="400,84" backgroundColor="%(border)s" zPosition="2" />
            <eLabel position="30,530" size="396,80" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="30,530" size="10,80" backgroundColor="#dc2626" zPosition="4" />
            <widget name="key_red" position="54,530" size="358,80" font="Regular;26" halign="left" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="5" />

            <eLabel position="28,630" size="400,84" backgroundColor="%(border)s" zPosition="2" />
            <eLabel position="30,632" size="396,80" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="30,632" size="10,80" backgroundColor="#16a34a" zPosition="4" />
            <widget name="key_green" position="54,632" size="358,80" font="Regular;26" halign="left" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="5" />

            <eLabel position="28,732" size="400,84" backgroundColor="%(border)s" zPosition="2" />
            <eLabel position="30,734" size="396,80" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="30,734" size="10,80" backgroundColor="#d97706" zPosition="4" />
            <widget name="key_yellow" position="54,734" size="358,80" font="Regular;26" halign="left" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="5" />

            <eLabel position="28,834" size="400,84" backgroundColor="%(border)s" zPosition="2" />
            <eLabel position="30,836" size="396,80" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="30,836" size="10,80" backgroundColor="%(accent)s" zPosition="4" />
            <widget name="key_blue" position="54,836" size="358,80" font="Regular;26" halign="left" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="5" />

            <eLabel position="28,936" size="400,84" backgroundColor="%(accent)s" zPosition="2" />
            <eLabel position="30,938" size="396,80" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="30,938" size="10,80" backgroundColor="%(accent_l)s" zPosition="4" />
            <widget name="key_menu" position="54,938" size="358,80" font="Regular;25" halign="left" valign="center" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="5" />

            <!-- Right Main Canvas: Top Live Telemetry Ribbon -->
            <eLabel position="492,28" size="1392,54" backgroundColor="%(border)s" zPosition="1" />
            <eLabel position="494,30" size="1388,50" backgroundColor="%(bar)s" zPosition="2" />
            <eLabel position="494,30" size="8,50" backgroundColor="%(accent_l)s" zPosition="3" />
            <widget name="sysinfo" position="518,30" size="1348,50" font="Regular;22" valign="center" foregroundColor="%(muted)s" backgroundColor="%(bar)s" transparent="1" zPosition="4" />

            <!-- Right Main Canvas: Elevated Top Hero Spotlight Card -->
            <eLabel position="492,100" size="1392,268" backgroundColor="%(border)s" zPosition="1" />
            <eLabel position="494,102" size="1388,264" backgroundColor="%(panel)s" zPosition="2" />
            <eLabel position="494,102" size="1388,4" backgroundColor="%(accent)s" zPosition="3" />
            <widget name="detail_kicker" position="522,120" size="830,30" font="Regular;20" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />
            <widget name="detail_title" position="522,154" size="830,54" font="Regular;38" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />
            <widget name="detail_desc" position="522,216" size="830,134" font="Regular;23" foregroundColor="%(muted)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />

            <!-- Hero Inset Metadata Sub-Panel -->
            <eLabel position="1376,122" size="484,224" backgroundColor="%(border)s" zPosition="3" />
            <eLabel position="1378,124" size="480,220" backgroundColor="%(bar)s" zPosition="4" />
            <eLabel position="1378,124" size="480,3" backgroundColor="%(accent_l)s" zPosition="5" />
            <widget name="detail_meta" position="1398,142" size="440,186" font="Regular;22" valign="center" foregroundColor="%(txt)s" backgroundColor="%(bar)s" transparent="1" zPosition="6" />

            <!-- Right Main Canvas: Framed Catalog List Workspace -->
            <eLabel position="492,388" size="1392,622" backgroundColor="%(border)s" zPosition="1" />
            <eLabel position="494,390" size="1388,618" backgroundColor="%(panel)s" zPosition="2" />
            <eLabel position="494,390" size="1388,58" backgroundColor="%(bar)s" zPosition="3" />
            <eLabel position="494,448" size="1388,2" backgroundColor="%(accent)s" zPosition="4" />
            <widget name="list_title" position="522,396" size="1332,46" font="Regular;27" valign="center" foregroundColor="%(accent_l)s" backgroundColor="%(bar)s" transparent="1" zPosition="5" />
            <widget name="list" position="512,462" size="1352,534" font="Regular;28" itemHeight="59" foregroundColor="%(txt)s" backgroundColor="%(panel)s" foregroundColorSelected="#ffffff" backgroundColorSelected="%(accent)s" scrollbarMode="showOnDemand" enableWrapAround="1" zPosition="5" />

            <!-- Slim Bottom Guidance Strip -->
            <widget name="detail_hint" position="502,1024" size="1372,36" font="Regular;20" valign="center" foregroundColor="%(muted)s" backgroundColor="%(bg)s" transparent="1" zPosition="4" />
        </screen>
        """
        else:
            if layout_id == "mirror_split":
                body = """
            <eLabel position="60,152" size="630,788" backgroundColor="%(panel)s" zPosition="1" />
            <eLabel position="60,152" size="630,3" backgroundColor="%(accent)s" zPosition="2" />
            <eLabel position="60,938" size="630,2" backgroundColor="%(border)s" zPosition="2" />
            <widget name="detail_kicker" position="90,174" size="570,32" font="Regular;21" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_title" position="90,214" size="570,84" font="Regular;34" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <eLabel position="90,308" size="570,1" backgroundColor="%(border)s" zPosition="2" />
            <widget name="detail_meta" position="90,326" size="570,110" font="Regular;23" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_desc" position="90,450" size="570,220" font="Regular;24" foregroundColor="%(muted)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <eLabel position="90,695" size="570,1" backgroundColor="%(border)s" zPosition="2" />
            <widget name="detail_status" position="90,715" size="570,130" font="Regular;21" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_hint" position="90,868" size="570,50" font="Regular;20" foregroundColor="%(muted)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />

            <eLabel position="720,152" size="1140,788" backgroundColor="%(panel)s" zPosition="1" />
            <eLabel position="720,152" size="1140,2" backgroundColor="%(border)s" zPosition="2" />
            <eLabel position="720,938" size="1140,2" backgroundColor="%(border)s" zPosition="2" />
            <widget name="list_title" position="746,170" size="1088,42" font="Regular;26" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <eLabel position="746,218" size="1088,1" backgroundColor="%(border)s" zPosition="2" />
            <widget name="list" position="738,232" size="1104,690" font="Regular;28" itemHeight="60" foregroundColor="%(txt)s" backgroundColor="%(panel)s" foregroundColorSelected="#ffffff" backgroundColorSelected="%(accent)s" scrollbarMode="showOnDemand" enableWrapAround="1" zPosition="3" />
            """
            elif layout_id == "cinema_wide":
                body = """
            <eLabel position="60,146" size="1800,520" backgroundColor="%(panel)s" zPosition="1" />
            <eLabel position="60,146" size="1800,3" backgroundColor="%(accent)s" zPosition="2" />
            <eLabel position="60,664" size="1800,2" backgroundColor="%(border)s" zPosition="2" />
            <widget name="list_title" position="86,162" size="1748,40" font="Regular;26" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <eLabel position="86,208" size="1748,1" backgroundColor="%(border)s" zPosition="2" />
            <widget name="list" position="78,220" size="1764,432" font="Regular;28" itemHeight="54" foregroundColor="%(txt)s" backgroundColor="%(panel)s" foregroundColorSelected="#ffffff" backgroundColorSelected="%(accent)s" scrollbarMode="showOnDemand" enableWrapAround="1" zPosition="3" />

            <eLabel position="60,686" size="1800,260" backgroundColor="%(panel)s" zPosition="1" />
            <eLabel position="60,686" size="1800,3" backgroundColor="%(accent)s" zPosition="2" />
            <widget name="detail_kicker" position="88,700" size="860,28" font="Regular;20" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_title" position="88,732" size="860,46" font="Regular;32" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_desc" position="88,784" size="1120,104" font="Regular;22" foregroundColor="%(muted)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_hint" position="88,898" size="1120,34" font="Regular;20" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <eLabel position="1232,704" size="2,224" backgroundColor="%(border)s" zPosition="2" />
            <widget name="detail_meta" position="1256,704" size="580,104" font="Regular;21" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_status" position="1256,822" size="580,108" font="Regular;20" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            """
            else:
                body = """
            <eLabel position="60,152" size="1140,788" backgroundColor="%(panel)s" zPosition="1" />
            <eLabel position="60,152" size="1140,2" backgroundColor="%(border)s" zPosition="2" />
            <eLabel position="60,938" size="1140,2" backgroundColor="%(border)s" zPosition="2" />
            <widget name="list_title" position="86,170" size="1088,42" font="Regular;26" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <eLabel position="86,218" size="1088,1" backgroundColor="%(border)s" zPosition="2" />
            <widget name="list" position="78,232" size="1104,690" font="Regular;28" itemHeight="60" foregroundColor="%(txt)s" backgroundColor="%(panel)s" foregroundColorSelected="#ffffff" backgroundColorSelected="%(accent)s" scrollbarMode="showOnDemand" enableWrapAround="1" zPosition="3" />

            <eLabel position="1230,152" size="630,788" backgroundColor="%(panel)s" zPosition="1" />
            <eLabel position="1230,152" size="630,3" backgroundColor="%(accent)s" zPosition="2" />
            <eLabel position="1230,938" size="630,2" backgroundColor="%(border)s" zPosition="2" />
            <widget name="detail_kicker" position="1260,174" size="570,32" font="Regular;21" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_title" position="1260,214" size="570,84" font="Regular;34" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <eLabel position="1260,308" size="570,1" backgroundColor="%(border)s" zPosition="2" />
            <widget name="detail_meta" position="1260,326" size="570,110" font="Regular;23" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_desc" position="1260,450" size="570,220" font="Regular;24" foregroundColor="%(muted)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <eLabel position="1260,695" size="570,1" backgroundColor="%(border)s" zPosition="2" />
            <widget name="detail_status" position="1260,715" size="570,130" font="Regular;21" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_hint" position="1260,868" size="570,50" font="Regular;20" foregroundColor="%(muted)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            """

            tpl = """
        <screen name="Mizou1984StoreScreen" position="0,0" size="1920,1080" flags="wfNoBorder" backgroundColor="%(bg)s">
            <eLabel position="0,0" size="1920,1080" backgroundColor="%(bg)s" zPosition="0" />
            <eLabel position="0,0" size="1920,120" backgroundColor="%(bar)s" zPosition="1" />
            <eLabel position="0,120" size="1920,2" backgroundColor="%(border)s" zPosition="2" />

            <ePixmap pixmap="/usr/lib/enigma2/python/Plugins/Extensions/Mizou1984Store/plugin.png" position="50,12" size="250,98" alphatest="blend" scale="1" zPosition="3" />

            <widget name="header" position="324,22" size="980,48" font="Regular;38" foregroundColor="%(txt)s" backgroundColor="%(bar)s" transparent="1" zPosition="3" />
            <widget name="sysinfo" position="324,72" size="1020,34" font="Regular;22" foregroundColor="%(muted)s" backgroundColor="%(bar)s" transparent="1" zPosition="3" />
            <widget name="brand" position="1380,36" size="480,48" font="Regular;28" halign="right" foregroundColor="%(accent_l)s" backgroundColor="%(bar)s" transparent="1" zPosition="3" />
            """ + body + """
            <eLabel position="0,972" size="1920,108" backgroundColor="%(bar)s" zPosition="1" />
            <eLabel position="0,972" size="1920,2" backgroundColor="%(border)s" zPosition="2" />

            <eLabel position="60,992" size="350,6" backgroundColor="#dc2626" zPosition="2" />
            <widget name="key_red" position="60,1004" size="350,52" font="Regular;25" halign="center" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" zPosition="3" />

            <eLabel position="440,992" size="350,6" backgroundColor="#16a34a" zPosition="2" />
            <widget name="key_green" position="440,1004" size="350,52" font="Regular;25" halign="center" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" zPosition="3" />

            <eLabel position="820,992" size="350,6" backgroundColor="#d97706" zPosition="2" />
            <widget name="key_yellow" position="820,1004" size="350,52" font="Regular;25" halign="center" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" zPosition="3" />

            <eLabel position="1200,992" size="320,6" backgroundColor="%(accent)s" zPosition="2" />
            <widget name="key_blue" position="1200,1004" size="320,52" font="Regular;25" halign="center" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" zPosition="3" />

            <eLabel position="1550,992" size="310,6" backgroundColor="%(accent_l)s" zPosition="2" />
            <widget name="key_menu" position="1550,1004" size="310,52" font="Regular;23" halign="center" valign="center" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" zPosition="3" />
        </screen>
        """
    else:
        if layout_id == "fhd_grid_tv":
            cards = []
            for idx in range(9):
                col = idx % 3
                row = idx // 3
                cx = 448 + (col * 268)
                cy = 136 + (row * 166)
                cards.append(
                    '            <eLabel position="%d,%d" size="254,154" backgroundColor="%%(border)s" zPosition="3" />\n'
                    '            <widget name="grid_sel_%d" position="%d,%d" size="254,154" backgroundColor="%%(accent_l)s" zPosition="4" />\n'
                    '            <eLabel position="%d,%d" size="248,148" backgroundColor="%%(panel)s" zPosition="5" />\n'
                    '            <eLabel position="%d,%d" size="248,4" backgroundColor="%%(accent)s" zPosition="6" />\n'
                    '            <widget name="grid_icon_%d" position="%d,%d" size="64,64" alphatest="blend" scale="1" zPosition="7" />\n'
                    '            <widget name="grid_chk_%d" position="%d,%d" size="158,26" font="Regular;15" halign="right" foregroundColor="#34d399" backgroundColor="%%(panel)s" transparent="1" zPosition="7" />\n'
                    '            <widget name="grid_title_%d" position="%d,%d" size="230,42" font="Regular;17" valign="top" foregroundColor="%%(txt)s" backgroundColor="%%(panel)s" transparent="1" zPosition="7" />\n'
                    '            <widget name="grid_sub_%d" position="%d,%d" size="230,24" font="Regular;13" valign="center" foregroundColor="%%(muted)s" backgroundColor="%%(panel)s" transparent="1" zPosition="7" />'
                    % (
                        cx, cy,
                        idx, cx, cy,
                        cx + 3, cy + 3,
                        cx + 3, cy + 3,
                        idx, cx + 10, cy + 10,
                        idx, cx + 84, cy + 16,
                        idx, cx + 10, cy + 78,
                        idx, cx + 10, cy + 122,
                    )
                )
            grid_xml = "\n".join(cards)
            tpl = """
        <screen name="Mizou1984StoreScreen" position="0,0" size="1280,720" flags="wfNoBorder" backgroundColor="%(bg)s">
            <eLabel position="0,0" size="1280,720" backgroundColor="%(bg)s" zPosition="0" />
            <eLabel position="0,0" size="1280,74" backgroundColor="%(bar)s" zPosition="1" />
            <eLabel position="0,0" size="1280,3" backgroundColor="%(accent_l)s" zPosition="2" />
            <eLabel position="0,72" size="1280,2" backgroundColor="%(border)s" zPosition="2" />

            <ePixmap pixmap="/usr/lib/enigma2/python/Plugins/Extensions/Mizou1984Store/plugin.png" position="24,8" size="140,56" alphatest="blend" scale="1" zPosition="3" />
            <widget name="header" position="176,10" size="760,28" font="Regular;22" foregroundColor="%(txt)s" backgroundColor="%(bar)s" transparent="1" zPosition="3" />
            <widget name="sysinfo" position="176,40" size="840,24" font="Regular;14" foregroundColor="%(accent_l)s" backgroundColor="%(bar)s" transparent="1" zPosition="3" />
            <widget name="brand" position="1020,18" size="236,30" font="Regular;17" halign="right" foregroundColor="%(txt)s" backgroundColor="%(bar)s" transparent="1" zPosition="3" />

            <!-- Mini-TV Frame (720p) -->
            <eLabel position="24,84" size="392,32" backgroundColor="%(panel)s" zPosition="2" />
            <eLabel position="24,84" size="392,3" backgroundColor="%(accent)s" zPosition="3" />
            <eLabel position="24,84" size="10,228" backgroundColor="%(panel)s" zPosition="2" />
            <eLabel position="406,84" size="10,228" backgroundColor="%(panel)s" zPosition="2" />
            <eLabel position="24,302" size="392,10" backgroundColor="%(panel)s" zPosition="2" />
            <widget name="minitv_title" position="34,90" size="372,20" font="Regular;14" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />
            <widget source="session.VideoPicture" render="Pig" position="34,116" size="372,186" backgroundColor="transparent" zPosition="5" />

            <!-- Left Inspector Card (720p) -->
            <eLabel position="24,322" size="392,316" backgroundColor="%(border)s" zPosition="1" />
            <eLabel position="26,324" size="388,312" backgroundColor="%(panel)s" zPosition="2" />
            <eLabel position="26,324" size="388,3" backgroundColor="%(accent)s" zPosition="3" />
            <widget name="detail_kicker" position="34,332" size="372,20" font="Regular;13" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />
            <widget name="detail_title" position="34,354" size="372,44" font="Regular;20" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />
            <widget name="detail_meta" position="34,402" size="372,64" font="Regular;14" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />
            <widget name="detail_desc" position="34,470" size="372,88" font="Regular;14" foregroundColor="%(muted)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />
            <widget name="detail_status" position="34,564" size="372,46" font="Regular;13" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />
            <widget name="detail_hint" position="34,612" size="372,20" font="Regular;12" foregroundColor="%(muted)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />

            <!-- Right 3x3 HD Icon Grid Workspace -->
            <eLabel position="432,84" size="824,554" backgroundColor="%(border)s" zPosition="1" />
            <eLabel position="434,86" size="820,550" backgroundColor="%(bar)s" zPosition="2" />
            <eLabel position="434,86" size="820,40" backgroundColor="%(panel)s" zPosition="2" />
            <eLabel position="434,126" size="820,2" backgroundColor="%(accent)s" zPosition="3" />
            <widget name="list_title" position="448,90" size="580,28" font="Regular;18" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />
            <widget name="grid_page" position="1034,90" size="206,28" font="Regular;15" halign="right" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />
""" + grid_xml + """

            <eLabel position="0,646" size="1280,74" backgroundColor="%(bar)s" zPosition="1" />
            <eLabel position="36,658" size="224,4" backgroundColor="#dc2626" zPosition="2" />
            <widget name="key_red" position="36,666" size="224,40" font="Regular;18" halign="center" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="276,658" size="224,4" backgroundColor="#16a34a" zPosition="2" />
            <widget name="key_green" position="276,666" size="224,40" font="Regular;18" halign="center" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="516,658" size="234,4" backgroundColor="#d97706" zPosition="2" />
            <widget name="key_yellow" position="516,666" size="234,40" font="Regular;18" halign="center" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="766,658" size="234,4" backgroundColor="%(accent)s" zPosition="2" />
            <widget name="key_blue" position="766,666" size="234,40" font="Regular;18" halign="center" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="1016,658" size="228,4" backgroundColor="%(accent_l)s" zPosition="2" />
            <widget name="key_menu" position="1016,666" size="228,40" font="Regular;17" halign="center" valign="center" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" zPosition="3" />
        </screen>
        """
        elif layout_id == "aurora_dock":
            tpl = """
        <screen name="Mizou1984StoreScreen" position="0,0" size="1280,720" flags="wfNoBorder" backgroundColor="%(bg)s">
            <eLabel position="0,0" size="1280,720" backgroundColor="%(bg)s" zPosition="0" />

            <!-- Left Vertical Command Rail (HD 720p) -->
            <eLabel position="0,0" size="304,720" backgroundColor="%(bar)s" zPosition="1" />
            <eLabel position="0,0" size="304,4" backgroundColor="%(accent_l)s" zPosition="2" />
            <eLabel position="304,0" size="2,720" backgroundColor="%(border)s" zPosition="2" />

            <!-- Framed Brand Card -->
            <eLabel position="18,18" size="268,176" backgroundColor="%(border)s" zPosition="2" />
            <eLabel position="20,20" size="264,172" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="20,20" size="264,3" backgroundColor="%(accent)s" zPosition="4" />
            <ePixmap pixmap="/usr/lib/enigma2/python/Plugins/Extensions/Mizou1984Store/plugin.png" position="62,30" size="180,70" alphatest="blend" scale="1" zPosition="5" />
            <widget name="header" position="28,106" size="248,32" font="Regular;20" halign="center" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="5" />
            <eLabel position="52,142" size="200,1" backgroundColor="%(border)s" zPosition="5" />
            <widget name="brand" position="28,148" size="248,34" font="Regular;15" halign="center" valign="center" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="5" />

            <!-- Sidebar Live Status Card -->
            <eLabel position="18,208" size="268,112" backgroundColor="%(border)s" zPosition="2" />
            <eLabel position="20,210" size="264,108" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="20,210" size="4,108" backgroundColor="%(accent)s" zPosition="4" />
            <widget name="detail_status" position="32,218" size="244,92" font="Regular;14" valign="center" foregroundColor="%(muted)s" backgroundColor="%(panel)s" transparent="1" zPosition="5" />

            <eLabel position="18,334" size="268,2" backgroundColor="%(border)s" zPosition="2" />

            <!-- Vertical Remote Command Dock -->
            <eLabel position="18,350" size="268,58" backgroundColor="%(border)s" zPosition="2" />
            <eLabel position="20,352" size="264,54" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="20,352" size="7,54" backgroundColor="#dc2626" zPosition="4" />
            <widget name="key_red" position="36,352" size="240,54" font="Regular;18" halign="left" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="5" />

            <eLabel position="18,420" size="268,58" backgroundColor="%(border)s" zPosition="2" />
            <eLabel position="20,422" size="264,54" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="20,422" size="7,54" backgroundColor="#16a34a" zPosition="4" />
            <widget name="key_green" position="36,422" size="240,54" font="Regular;18" halign="left" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="5" />

            <eLabel position="18,490" size="268,58" backgroundColor="%(border)s" zPosition="2" />
            <eLabel position="20,492" size="264,54" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="20,492" size="7,54" backgroundColor="#d97706" zPosition="4" />
            <widget name="key_yellow" position="36,492" size="240,54" font="Regular;18" halign="left" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="5" />

            <eLabel position="18,560" size="268,58" backgroundColor="%(border)s" zPosition="2" />
            <eLabel position="20,562" size="264,54" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="20,562" size="7,54" backgroundColor="%(accent)s" zPosition="4" />
            <widget name="key_blue" position="36,562" size="240,54" font="Regular;18" halign="left" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="5" />

            <eLabel position="18,630" size="268,58" backgroundColor="%(accent)s" zPosition="2" />
            <eLabel position="20,632" size="264,54" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="20,632" size="7,54" backgroundColor="%(accent_l)s" zPosition="4" />
            <widget name="key_menu" position="36,632" size="240,54" font="Regular;17" halign="left" valign="center" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="5" />

            <!-- Right Main Canvas: Top Telemetry Strip -->
            <eLabel position="326,18" size="932,36" backgroundColor="%(border)s" zPosition="1" />
            <eLabel position="328,20" size="928,32" backgroundColor="%(bar)s" zPosition="2" />
            <eLabel position="328,20" size="6,32" backgroundColor="%(accent_l)s" zPosition="3" />
            <widget name="sysinfo" position="344,20" size="900,32" font="Regular;15" valign="center" foregroundColor="%(muted)s" backgroundColor="%(bar)s" transparent="1" zPosition="4" />

            <!-- Right Main Canvas: Top Hero Spotlight Card -->
            <eLabel position="326,66" size="932,180" backgroundColor="%(border)s" zPosition="1" />
            <eLabel position="328,68" size="928,176" backgroundColor="%(panel)s" zPosition="2" />
            <eLabel position="328,68" size="928,3" backgroundColor="%(accent)s" zPosition="3" />
            <widget name="detail_kicker" position="346,80" size="560,22" font="Regular;14" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />
            <widget name="detail_title" position="346,104" size="560,36" font="Regular;25" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />
            <widget name="detail_desc" position="346,144" size="560,88" font="Regular;16" foregroundColor="%(muted)s" backgroundColor="%(panel)s" transparent="1" zPosition="4" />

            <eLabel position="922,82" size="318,148" backgroundColor="%(border)s" zPosition="3" />
            <eLabel position="924,84" size="314,144" backgroundColor="%(bar)s" zPosition="4" />
            <eLabel position="924,84" size="314,2" backgroundColor="%(accent_l)s" zPosition="5" />
            <widget name="detail_meta" position="936,94" size="290,124" font="Regular;15" valign="center" foregroundColor="%(txt)s" backgroundColor="%(bar)s" transparent="1" zPosition="6" />

            <!-- Right Main Canvas: Framed Catalog List -->
            <eLabel position="326,258" size="932,420" backgroundColor="%(border)s" zPosition="1" />
            <eLabel position="328,260" size="928,416" backgroundColor="%(panel)s" zPosition="2" />
            <eLabel position="328,260" size="928,40" backgroundColor="%(bar)s" zPosition="3" />
            <eLabel position="328,300" size="928,2" backgroundColor="%(accent)s" zPosition="4" />
            <widget name="list_title" position="346,264" size="892,32" font="Regular;18" valign="center" foregroundColor="%(accent_l)s" backgroundColor="%(bar)s" transparent="1" zPosition="5" />
            <widget name="list" position="340,310" size="904,356" font="Regular;19" itemHeight="40" foregroundColor="%(txt)s" backgroundColor="%(panel)s" foregroundColorSelected="#ffffff" backgroundColorSelected="%(accent)s" scrollbarMode="showOnDemand" enableWrapAround="1" zPosition="5" />

            <!-- Slim Bottom Guidance Strip -->
            <widget name="detail_hint" position="334,686" size="916,24" font="Regular;14" valign="center" foregroundColor="%(muted)s" backgroundColor="%(bg)s" transparent="1" zPosition="4" />
        </screen>
        """
        else:
            if layout_id == "mirror_split":
                body = """
            <eLabel position="36,104" size="434,524" backgroundColor="%(panel)s" zPosition="1" />
            <eLabel position="36,104" size="434,3" backgroundColor="%(accent)s" zPosition="2" />
            <widget name="detail_kicker" position="56,118" size="394,24" font="Regular;15" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_title" position="56,148" size="394,60" font="Regular;24" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_meta" position="56,218" size="394,80" font="Regular;17" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_desc" position="56,308" size="394,150" font="Regular;17" foregroundColor="%(muted)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_status" position="56,470" size="394,94" font="Regular;15" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_hint" position="56,576" size="394,38" font="Regular;15" foregroundColor="%(muted)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />

            <eLabel position="490,104" size="754,524" backgroundColor="%(panel)s" zPosition="1" />
            <widget name="list_title" position="506,116" size="720,30" font="Regular;19" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="list" position="502,154" size="730,462" font="Regular;20" itemHeight="42" foregroundColor="%(txt)s" backgroundColor="%(panel)s" foregroundColorSelected="#ffffff" backgroundColorSelected="%(accent)s" scrollbarMode="showOnDemand" enableWrapAround="1" zPosition="3" />
            """
            elif layout_id == "cinema_wide":
                body = """
            <eLabel position="36,100" size="1208,348" backgroundColor="%(panel)s" zPosition="1" />
            <eLabel position="36,100" size="1208,3" backgroundColor="%(accent)s" zPosition="2" />
            <widget name="list_title" position="52,110" size="1176,28" font="Regular;19" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="list" position="48,144" size="1184,296" font="Regular;20" itemHeight="37" foregroundColor="%(txt)s" backgroundColor="%(panel)s" foregroundColorSelected="#ffffff" backgroundColorSelected="%(accent)s" scrollbarMode="showOnDemand" enableWrapAround="1" zPosition="3" />

            <eLabel position="36,462" size="1208,168" backgroundColor="%(panel)s" zPosition="1" />
            <eLabel position="36,462" size="1208,3" backgroundColor="%(accent)s" zPosition="2" />
            <widget name="detail_kicker" position="54,472" size="720,22" font="Regular;14" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_title" position="54,496" size="720,34" font="Regular;22" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_desc" position="54,534" size="740,62" font="Regular;15" foregroundColor="%(muted)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_hint" position="54,600" size="740,24" font="Regular;14" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_meta" position="814,474" size="414,72" font="Regular;15" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_status" position="814,552" size="414,72" font="Regular;14" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            """
            else:
                body = """
            <eLabel position="36,104" size="754,524" backgroundColor="%(panel)s" zPosition="1" />
            <widget name="list_title" position="52,116" size="720,30" font="Regular;19" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="list" position="48,154" size="730,462" font="Regular;20" itemHeight="42" foregroundColor="%(txt)s" backgroundColor="%(panel)s" foregroundColorSelected="#ffffff" backgroundColorSelected="%(accent)s" scrollbarMode="showOnDemand" enableWrapAround="1" zPosition="3" />

            <eLabel position="810,104" size="434,524" backgroundColor="%(panel)s" zPosition="1" />
            <eLabel position="810,104" size="434,3" backgroundColor="%(accent)s" zPosition="2" />
            <widget name="detail_kicker" position="830,118" size="394,24" font="Regular;15" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_title" position="830,148" size="394,60" font="Regular;24" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_meta" position="830,218" size="394,80" font="Regular;17" foregroundColor="%(txt)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_desc" position="830,308" size="394,150" font="Regular;17" foregroundColor="%(muted)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_status" position="830,470" size="394,94" font="Regular;15" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            <widget name="detail_hint" position="830,576" size="394,38" font="Regular;15" foregroundColor="%(muted)s" backgroundColor="%(panel)s" transparent="1" zPosition="3" />
            """

            tpl = """
        <screen name="Mizou1984StoreScreen" position="0,0" size="1280,720" flags="wfNoBorder" backgroundColor="%(bg)s">
            <eLabel position="0,0" size="1280,720" backgroundColor="%(bg)s" zPosition="0" />
            <eLabel position="0,0" size="1280,84" backgroundColor="%(bar)s" zPosition="1" />
            <eLabel position="0,84" size="1280,2" backgroundColor="%(border)s" zPosition="2" />

            <ePixmap pixmap="/usr/lib/enigma2/python/Plugins/Extensions/Mizou1984Store/plugin.png" position="30,8" size="176,68" alphatest="blend" scale="1" zPosition="3" />

            <widget name="header" position="222,14" size="660,34" font="Regular;26" foregroundColor="%(txt)s" backgroundColor="%(bar)s" transparent="1" zPosition="3" />
            <widget name="sysinfo" position="222,50" size="700,24" font="Regular;16" foregroundColor="%(muted)s" backgroundColor="%(bar)s" transparent="1" zPosition="3" />
            <widget name="brand" position="940,26" size="304,34" font="Regular;20" halign="right" foregroundColor="%(accent_l)s" backgroundColor="%(bar)s" transparent="1" zPosition="3" />
            """ + body + """
            <eLabel position="0,646" size="1280,74" backgroundColor="%(bar)s" zPosition="1" />
            <eLabel position="36,658" size="224,4" backgroundColor="#dc2626" zPosition="2" />
            <widget name="key_red" position="36,666" size="224,40" font="Regular;18" halign="center" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="276,658" size="224,4" backgroundColor="#16a34a" zPosition="2" />
            <widget name="key_green" position="276,666" size="224,40" font="Regular;18" halign="center" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="516,658" size="234,4" backgroundColor="#d97706" zPosition="2" />
            <widget name="key_yellow" position="516,666" size="234,40" font="Regular;18" halign="center" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="766,658" size="234,4" backgroundColor="%(accent)s" zPosition="2" />
            <widget name="key_blue" position="766,666" size="234,40" font="Regular;18" halign="center" valign="center" foregroundColor="%(txt)s" backgroundColor="%(panel)s" zPosition="3" />
            <eLabel position="1016,658" size="228,4" backgroundColor="%(accent_l)s" zPosition="2" />
            <widget name="key_menu" position="1016,666" size="228,40" font="Regular;17" halign="center" valign="center" foregroundColor="%(accent_l)s" backgroundColor="%(panel)s" zPosition="3" />
        </screen>
        """

    return tpl % {
        "bg": bg,
        "bar": bar,
        "panel": panel,
        "border": border,
        "accent": accent,
        "accent_l": accent_l,
        "txt": txt,
        "muted": muted,
    }


def is_valid_version(val):
    if not val:
        return False
    return bool(re.match(r"^[0-9A-Za-z._-]{1,24}$", val.strip()))


def is_safe_pkg_name(name):
    return bool(name and re.match(r"^[a-zA-Z0-9._+-]{2,128}$", name))


def is_safe_remove_path(path):
    if not path or ".." in path:
        return False
    allowed_roots = (
        "/usr/lib/enigma2/python/Plugins/Extensions/",
        "/usr/share/enigma2/",
        "/usr/bin/",
    )
    real_p = os.path.realpath(path)
    if "Mizou1984Store" in real_p:
        return False
    for root in allowed_roots:
        if real_p.startswith(root) and len(real_p) > len(root):
            base = real_p[len(root):]
            if "/" not in base and re.match(r"^[a-zA-Z0-9._+-]+$", base):
                return True
    return False


def run_cmd_capture(args):
    try:
        proc = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
        out, _err = proc.communicate()
        if isinstance(out, bytes):
            return out.decode("utf-8", "ignore")
        return str(out)
    except Exception:
        return ""


def is_softcam_name(name):
    low = name.lower()
    for kw in SOFTCAM_KEYWORDS:
        if kw in low:
            return True
    return False


def scan_installed_items(filter_kind="all"):
    items = []
    seen_keys = set()

    # 1. Scan system packages (opkg or dpkg)
    if filter_kind != "manual":
        if IS_DREAMOS:
            raw = run_cmd_capture(["dpkg-query", "-W", "-f=${Package}\t${Version}\n"])
        else:
            raw = run_cmd_capture(["opkg", "list-installed"])

        for line in raw.splitlines():
            line = line.strip()
            if not line:
                continue
            pkg = ""
            ver = ""
            if IS_DREAMOS:
                parts = line.split("\t")
                pkg = parts[0].strip()
                ver = parts[1].strip() if len(parts) > 1 else ""
            else:
                if " - " in line:
                    parts = line.split(" - ", 1)
                    pkg = parts[0].strip()
                    ver = parts[1].strip()
                else:
                    parts = line.split()
                    pkg = parts[0].strip() if parts else ""
                    ver = parts[1].strip() if len(parts) > 1 else ""

            if not is_safe_pkg_name(pkg):
                continue
            low = pkg.lower()
            if "mizou1984" in low:
                continue

            is_cam = is_softcam_name(low)
            is_skin = low.startswith("enigma2-plugin-skins-")
            is_plugin = (
                low.startswith("enigma2-plugin-extensions-")
                or low.startswith("enigma2-plugin-systemplugins-")
                or low.startswith("enigma2-plugin-picons-")
                or low.startswith("enigma2-plugin-settings-")
                or low.startswith("enigma2-plugin-softcams-")
            )

            bucket = "other_pkg"
            if is_cam:
                bucket = "softcams"
            elif is_skin:
                bucket = "skins"
            elif is_plugin:
                bucket = "plugins"

            if filter_kind == "all":
                if not (is_cam or is_skin or is_plugin or low.startswith("enigma2-plugin-")):
                    continue
            elif filter_kind == "plugins" and bucket != "plugins":
                continue
            elif filter_kind == "softcams" and bucket != "softcams":
                continue
            elif filter_kind == "skins" and bucket != "skins":
                continue
            elif filter_kind == "other_pkg":
                if bucket != "other_pkg":
                    continue
                if not (low.startswith("enigma2-") or "feed" in low or "picon" in low or "panel" in low or "iptv" in low or "epg" in low or "wireguard" in low):
                    continue

            key = "pkg:" + pkg
            if key in seen_keys:
                continue
            seen_keys.add(key)
            tag = "[CAM]" if is_cam else ("[SKIN]" if is_skin else ("[PLUGIN]" if is_plugin else "[PKG]"))
            items.append({
                "kind": "pkg",
                "bucket": bucket,
                "name": pkg,
                "version": ver or "installed",
                "target": pkg,
                "tag": tag,
            })

    # 2. Scan manual folders & softcam binaries
    if filter_kind in ("all", "manual", "plugins", "softcams", "skins"):
        ext_root = "/usr/lib/enigma2/python/Plugins/Extensions"
        if filter_kind in ("all", "manual", "plugins") and os.path.isdir(ext_root):
            try:
                for entry in sorted(os.listdir(ext_root)):
                    if entry in ("Mizou1984Store", "__pycache__") or entry.startswith("."):
                        continue
                    full_p = os.path.join(ext_root, entry)
                    if os.path.isdir(full_p) and is_safe_remove_path(full_p):
                        key = "dir:" + full_p
                        if key not in seen_keys:
                            seen_keys.add(key)
                            items.append({
                                "kind": "dir",
                                "bucket": "manual",
                                "name": entry,
                                "version": "folder",
                                "target": full_p,
                                "tag": "[DIR]",
                            })
            except Exception:
                pass

        skin_root = "/usr/share/enigma2"
        if filter_kind in ("all", "manual", "skins") and os.path.isdir(skin_root):
            try:
                for entry in sorted(os.listdir(skin_root)):
                    if entry in PROTECTED_SKIN_DIRS or entry.startswith("."):
                        continue
                    full_p = os.path.join(skin_root, entry)
                    if os.path.isdir(full_p) and os.path.isfile(os.path.join(full_p, "skin.xml")) and is_safe_remove_path(full_p):
                        key = "dir:" + full_p
                        if key not in seen_keys:
                            seen_keys.add(key)
                            items.append({
                                "kind": "dir",
                                "bucket": "skins",
                                "name": entry,
                                "version": "skin-dir",
                                "target": full_p,
                                "tag": "[SKIN-DIR]",
                            })
            except Exception:
                pass

        bin_root = "/usr/bin"
        if filter_kind in ("all", "manual", "softcams") and os.path.isdir(bin_root):
            try:
                for entry in sorted(os.listdir(bin_root)):
                    low = entry.lower()
                    if any(low.startswith(k) for k in ("oscam", "ncam", "cccam", "gcam", "powercam", "revcam", "ultracam", "mgcamd", "wicardd", "doscam", "gbox")):
                        full_p = os.path.join(bin_root, entry)
                        if os.path.isfile(full_p) and is_safe_remove_path(full_p):
                            key = "bin:" + full_p
                            if key not in seen_keys:
                                seen_keys.add(key)
                                items.append({
                                    "kind": "bin",
                                    "bucket": "softcams",
                                    "name": entry,
                                    "version": "binary",
                                    "target": full_p,
                                    "tag": "[EMU-BIN]",
                                })
            except Exception:
                pass

    items.sort(key=lambda x: (x.get("tag", ""), x.get("name", "").lower()))
    return items


def build_remove_command(item):
    kind = item.get("kind")
    target = item.get("target", "")
    if kind == "pkg" and is_safe_pkg_name(target):
        if IS_DREAMOS:
            return 'dpkg --remove --force-depends "%s" || apt-get remove -y "%s"' % (target, target)
        return 'opkg remove --force-depends "%s"' % target
    if kind in ("dir", "bin") and is_safe_remove_path(target):
        return 'rm -rf "%s" && echo "[mizou1984] Removed %s successfully."' % (target, target)
    return 'echo "[mizou1984] Refused unsafe removal target."'


MODULE_TO_PKG = {
    "requests": "requests",
    "bs4": "beautifulsoup4",
    "lxml": "lxml",
    "PIL": "pillow",
    "six": "six",
    "urllib3": "urllib3",
    "Crypto": "pycryptodome",
    "Cryptodome": "pycryptodome",
    "twisted": "twisted-web",
    "sqlite3": "sqlite3",
    "rarfile": "rarfile",
    "dateutil": "dateutil",
    "certifi": "certifi",
    "chardet": "chardet",
    "charset_normalizer": "charset-normalizer",
    "idna": "idna",
    "future": "future",
    "html5lib": "html5lib",
    "aiohttp": "aiohttp",
    "cloudscraper": "cloudscraper",
    "yaml": "pyyaml",
    "pytz": "pytz",
    "simplejson": "simplejson",
    "feedparser": "feedparser",
    "socks": "pysocks",
    "websocket": "websocket-client",
    "mutagen": "mutagen",
    "psutil": "psutil",
    "pycurl": "pycurl",
    "OpenSSL": "pyopenssl",
    "cryptography": "cryptography",
    "attr": "attrs",
    "googletrans": "googletrans",
    "deep_translator": "deep-translator",
    "fuzzywuzzy": "fuzzywuzzy",
    "Levenshtein": "levenshtein",
    "xmltodict": "xmltodict",
    "unidecode": "unidecode",
}


def _get_py_magic():
    try:
        if sys.version_info[0] >= 3:
            import importlib.util
            return importlib.util.MAGIC_NUMBER[:4]
        import imp
        return imp.get_magic()[:4]
    except Exception:
        return None


def _check_mod_available(mod_name):
    try:
        if sys.version_info[0] >= 3:
            import importlib.util
            return importlib.util.find_spec(mod_name) is not None
        import imp
        imp.find_module(mod_name)
        return True
    except Exception:
        return False


def _read_recent_crash_errors():
    crash_map = {}
    search_dirs = ("/home/root/logs", "/media/hdd", "/tmp")
    files = []
    for d in search_dirs:
        if not os.path.isdir(d):
            continue
        try:
            for fn in os.listdir(d):
                low = fn.lower()
                if ("enigma2_crash" in low or low.startswith("crash")) and low.endswith(".log"):
                    fp = os.path.join(d, fn)
                    try:
                        files.append((os.path.getmtime(fp), fp))
                    except Exception:
                        pass
        except Exception:
            pass
    files.sort(key=lambda x: x[0], reverse=True)
    pat_plugin = re.compile(r"Plugins/(?:Extensions|SystemPlugins)/([A-Za-z0-9._-]+)")
    for _mt, fp in files[:3]:
        try:
            with open(fp, "rb") as f:
                data = f.read()[-16384:].decode("utf-8", "ignore")
            lines = data.splitlines()
            last_err = ""
            for ln in reversed(lines):
                s = ln.strip()
                if s and any(k in s for k in ("Error:", "Exception:", "No module named", "SyntaxError", "ImportError", "AttributeError", "KeyError")):
                    last_err = s[:120]
                    break
            if not last_err:
                continue
            for m in pat_plugin.finditer(data):
                folder = m.group(1)
                if folder and folder != "Mizou1984Store" and folder not in crash_map:
                    crash_map[folder] = last_err
        except Exception:
            pass
    return crash_map


def is_safe_plugin_dir(path):
    if not path or ".." in path:
        return False
    allowed_roots = (
        "/usr/lib/enigma2/python/Plugins/Extensions/",
        "/usr/lib/enigma2/python/Plugins/SystemPlugins/",
        "/usr/lib64/enigma2/python/Plugins/Extensions/",
        "/usr/lib64/enigma2/python/Plugins/SystemPlugins/",
    )
    real_p = os.path.realpath(path)
    for root in allowed_roots:
        if real_p.startswith(root) and len(real_p) > len(root):
            base = real_p[len(root):]
            if "/" not in base and re.match(r"^[a-zA-Z0-9._+-]+$", base):
                return True
    return False


def _get_broken_pkgs():
    broken = {}
    try:
        if IS_DREAMOS:
            out = run_cmd_capture(["dpkg", "-l"])
            for ln in out.splitlines():
                parts = ln.split()
                if len(parts) >= 2 and parts[0] in ("iU", "iF", "iH", "rc", "pH"):
                    if "enigma2-plugin-" in parts[1].lower():
                        broken[parts[1].lower()] = parts[0]
        else:
            out = run_cmd_capture(["opkg", "status"])
            cur_pkg = ""
            for ln in out.splitlines():
                if ln.startswith("Package:"):
                    cur_pkg = ln.split(":", 1)[1].strip().lower()
                elif ln.startswith("Status:") and cur_pkg:
                    st = ln.split(":", 1)[1].strip().lower()
                    if "enigma2-plugin-" in cur_pkg and any(w in st for w in ("half-installed", "half-configured", "unpacked", "not-installed")):
                        broken[cur_pkg] = st
                elif not ln.strip():
                    cur_pkg = ""
    except Exception:
        pass
    return broken


def _norm_key(s):
    return re.sub(r"[^a-z0-9]", "", to_e2_str(s).lower())


def _match_catalog_plugin(folder_name, catalog):
    fn_key = _norm_key(folder_name)
    if not fn_key or len(fn_key) < 3:
        return None
    best = None
    best_score = 0
    for p in catalog:
        pid_key = _norm_key(p.get("id", ""))
        pname_key = _norm_key(p.get("name", ""))
        if not pid_key:
            continue
        score = 0
        if fn_key == pid_key or fn_key == pname_key:
            score = 100
        elif fn_key in pname_key or fn_key in pid_key:
            score = 70
        elif len(pid_key) >= 5 and pid_key in fn_key:
            score = 60
        if score > best_score:
            best_score = score
            best = p
    return best if best_score >= 60 else None


def _extract_third_party_imports(py_path, local_names):
    found = []
    try:
        with open(py_path, "rb") as f:
            src = f.read(65536).decode("utf-8", "ignore")
        lines = src.splitlines()
        in_try = False
        try_indent = -1
        for raw_ln in lines:
            stripped = raw_ln.strip()
            if not stripped or stripped.startswith("#"):
                continue
            indent = len(raw_ln) - len(raw_ln.lstrip(" \t"))
            if stripped.startswith("try:"):
                in_try = True
                try_indent = indent
                continue
            if in_try and indent <= try_indent and not stripped.startswith(("except", "finally", "else:")):
                in_try = False
                try_indent = -1
            if in_try:
                continue
            m1 = re.match(r"^from\s+([A-Za-z0-9_]+)(?:\.[A-Za-z0-9_.]+)?\s+import\s+", stripped)
            m2 = re.match(r"^import\s+([A-Za-z0-9_]+)", stripped)
            mod = None
            if m1:
                mod = m1.group(1)
            elif m2:
                mod = m2.group(1)
            if mod and mod in MODULE_TO_PKG and mod not in local_names and mod not in found:
                found.append(mod)
    except Exception:
        pass
    return found


def scan_plugins_health(catalog=None, roots=None):
    if catalog is None:
        catalog = PLUGIN_CATALOG
    is_default_roots = roots is None
    if is_default_roots:
        roots = [
            ("Extensions", "/usr/lib/enigma2/python/Plugins/Extensions"),
            ("SystemPlugins", "/usr/lib/enigma2/python/Plugins/SystemPlugins"),
            ("Extensions", "/usr/lib64/enigma2/python/Plugins/Extensions"),
            ("SystemPlugins", "/usr/lib64/enigma2/python/Plugins/SystemPlugins"),
        ]
    py_magic = _get_py_magic()
    crash_map = _read_recent_crash_errors() if is_default_roots else {}
    broken_pkgs = _get_broken_pkgs() if is_default_roots else {}
    seen_paths = set()
    results = []

    for scope, root_dir in roots:
        if not os.path.isdir(root_dir):
            continue
        try:
            entries = sorted(os.listdir(root_dir))
        except Exception:
            continue
        for entry in entries:
            if entry.startswith(".") or entry == "__pycache__":
                continue
            full_p = os.path.join(root_dir, entry)
            if not os.path.isdir(full_p):
                continue
            real_p = os.path.realpath(full_p)
            if real_p in seen_paths:
                continue
            seen_paths.add(real_p)

            try:
                files = os.listdir(full_p)
            except Exception:
                files = []

            local_mods = set([os.path.splitext(fn)[0] for fn in files])
            has_plugin_py = os.path.isfile(os.path.join(full_p, "plugin.py"))
            has_plugin_pyc = os.path.isfile(os.path.join(full_p, "plugin.pyc")) or os.path.isfile(os.path.join(full_p, "plugin.pyo"))
            has_init = (
                os.path.isfile(os.path.join(full_p, "__init__.py"))
                or os.path.isfile(os.path.join(full_p, "__init__.pyc"))
                or os.path.isfile(os.path.join(full_p, "__init__.pyo"))
            )

            status = "healthy"
            reasons = []
            fixes = []
            fix_flags = []
            missing_mods = []
            matched_pkg = None
            entry_norm = _norm_key(entry)

            for bp_name, bp_st in broken_pkgs.items():
                if entry_norm and len(entry_norm) >= 4 and entry_norm in _norm_key(bp_name):
                    matched_pkg = bp_name
                    status = "broken"
                    reasons.append("Broken package state: %s (%s)" % (bp_name, bp_st))
                    fixes.append("Reconfigure & reinstall %s" % bp_name)
                    fix_flags.append("pkg_fix")
                    break

            if not files or (not has_plugin_py and not has_plugin_pyc):
                status = "broken"
                reasons.append("Missing core entry file (plugin.py / plugin.pyc)")
                fixes.append("Reinstall plugin from official source or clean leftover folder")
                fix_flags.append("reinstall")

            if has_plugin_py and os.path.getsize(os.path.join(full_p, "plugin.py")) == 0:
                status = "broken"
                reasons.append("Empty/corrupted plugin.py (0 bytes)")
                fixes.append("Reinstall plugin from official source")
                fix_flags.append("reinstall")

            stale_pyc = False
            bad_pyc_only = False
            if py_magic is not None:
                for fn in files:
                    if fn.endswith(".pyc"):
                        fp = os.path.join(full_p, fn)
                        try:
                            with open(fp, "rb") as f:
                                hdr = f.read(4)
                            if len(hdr) == 4 and hdr != py_magic:
                                py_counterpart = os.path.join(full_p, fn[:-1])
                                if os.path.isfile(py_counterpart):
                                    stale_pyc = True
                                else:
                                    bad_pyc_only = True
                        except Exception:
                            pass

            if bad_pyc_only:
                status = "broken"
                reasons.append("Incompatible compiled .pyc bytecode for Python %d.%d" % (sys.version_info[0], sys.version_info[1]))
                fixes.append("Reinstall Python %d.%d compatible version" % (sys.version_info[0], sys.version_info[1]))
                fix_flags.append("reinstall")
            elif stale_pyc:
                if status == "healthy":
                    status = "stopped"
                reasons.append("Stale .pyc bytecode from older Python version")
                fixes.append("Purge stale .pyc & recompile with current Python")
                fix_flags.append("clean_pyc")

            syntax_err = None
            py_files = [fn for fn in sorted(files) if fn.endswith(".py")][:12]
            if has_plugin_py and "plugin.py" in py_files:
                py_files.remove("plugin.py")
                py_files.insert(0, "plugin.py")
            for fn in py_files:
                fp = os.path.join(full_p, fn)
                try:
                    with open(fp, "rb") as f:
                        src = f.read()
                    compile(src, fp, "exec")
                except SyntaxError as se:
                    syntax_err = "%s line %s: %s" % (fn, getattr(se, "lineno", "?"), getattr(se, "msg", "SyntaxError"))
                    break
                except Exception:
                    pass

            if syntax_err:
                status = "broken"
                reasons.append("Python %d.%d syntax error (%s)" % (sys.version_info[0], sys.version_info[1], syntax_err))
                fixes.append("Reinstall updated Python %d compatible plugin" % sys.version_info[0])
                fix_flags.append("reinstall")

            if has_plugin_py:
                req_mods = _extract_third_party_imports(os.path.join(full_p, "plugin.py"), local_mods)
                for extra_fn in py_files[:5]:
                    if extra_fn != "plugin.py":
                        for extra_m in _extract_third_party_imports(os.path.join(full_p, extra_fn), local_mods):
                            if extra_m not in req_mods:
                                req_mods.append(extra_m)
                if entry.lower() == "lcd4linux":
                    for lcd_m in ("dateutil", "PIL", "six"):
                        if lcd_m not in req_mods:
                            req_mods.append(lcd_m)
                for mname in req_mods:
                    if not _check_mod_available(mname):
                        missing_mods.append(mname)
                if missing_mods:
                    if status == "healthy":
                        status = "stopped"
                    pkgs_lbl = ", ".join([MODULE_TO_PKG.get(m, m) for m in missing_mods])
                    reasons.append("Missing Python module(s): %s" % ", ".join(missing_mods))
                    fixes.append("Install missing packages: %s" % pkgs_lbl)
                    fix_flags.append("install_deps")

            if (has_plugin_py or has_plugin_pyc) and not has_init:
                if status == "healthy":
                    status = "stopped"
                reasons.append("Missing __init__.py (Enigma2 cannot register plugin)")
                fixes.append("Create missing __init__.py file")
                fix_flags.append("create_init")

            bad_sh = []
            for fn in files:
                if fn.endswith(".sh"):
                    fp = os.path.join(full_p, fn)
                    try:
                        if os.path.isfile(fp) and not os.access(fp, os.X_OK):
                            bad_sh.append(fn)
                    except Exception:
                        pass
            if bad_sh:
                if status == "healthy":
                    status = "stopped"
                reasons.append("Non-executable script(s): %s" % ", ".join(bad_sh[:3]))
                fixes.append("Restore chmod +x execute permissions")
                fix_flags.append("chmod_sh")

            if entry in crash_map:
                if status == "healthy":
                    status = "stopped"
                reasons.append("Recent Enigma2 crash: %s" % crash_map[entry])
                fixes.append("Clean bytecode cache & reinstall latest version")
                fix_flags.append("clean_pyc")

            cat_match = _match_catalog_plugin(entry, catalog) if status != "healthy" else None
            if status == "healthy":
                reason_text = "All core files, syntax, Python dependencies & permissions verified OK."
                fix_summary = "No repair required."
            else:
                reason_text = " | ".join(reasons)
                if cat_match and ("reinstall" in fix_flags or entry in crash_map):
                    fixes.append("Official reinstall available: %s" % to_e2_str(cat_match.get("name", "")))
                fix_summary = " + ".join(fixes)

            results.append({
                "name": entry,
                "scope": scope,
                "path": full_p,
                "status": status,
                "reason": reason_text,
                "fix_summary": fix_summary,
                "fix_flags": fix_flags,
                "missing_mods": missing_mods,
                "matched_pkg": matched_pkg,
                "catalog_match": cat_match,
            })

    rank_map = {"broken": 0, "stopped": 1, "healthy": 2}
    results.sort(key=lambda x: (rank_map.get(x["status"], 9), x["name"].lower()))
    return results


def build_plugin_repair_cmd(item):
    path = item.get("path", "")
    name = item.get("name", "plugin")
    flags = item.get("fix_flags", [])
    missing_mods = item.get("missing_mods", [])
    matched_pkg = item.get("matched_pkg")
    cat_match = item.get("catalog_match")
    py_prefix = "python3-" if sys.version_info[0] >= 3 else "python-"
    py_bin = "python3" if sys.version_info[0] >= 3 else "python"
    steps = [
        'echo "============================================================"',
        'echo "[mizou1984 Doctor] Repairing: %s (%s)"' % (name, item.get("status", "")),
        'echo "============================================================"',
    ]

    if "create_init" in flags and path and is_safe_plugin_dir(path):
        steps.append('touch "%s/__init__.py" && echo "[OK] Created missing __init__.py"' % path)

    if "chmod_sh" in flags and path and is_safe_plugin_dir(path):
        steps.append('chmod 755 "%s"/*.sh 2>/dev/null; echo "[OK] Fixed .sh execute permissions"' % path)

    if ("clean_pyc" in flags or "reinstall" in flags) and path and is_safe_plugin_dir(path):
        steps.append(r'find "%s" \( -name "*.pyc" -o -name "*.pyo" \) -delete 2>/dev/null; rm -rf "%s/__pycache__" 2>/dev/null; %s -m compileall -q "%s" 2>/dev/null || true' % (path, path, py_bin, path))

    if "install_deps" in flags and missing_mods:
        pkgs = []
        pip_pkgs = []
        for m in missing_mods:
            p = MODULE_TO_PKG.get(m, m.lower())
            if is_safe_pkg_name(p):
                pkgs.append(py_prefix + p)
                pip_pkgs.append("python-dateutil" if p == "dateutil" else p)
        if pkgs:
            pkg_str = " ".join(pkgs)
            pip_str = " ".join(pip_pkgs)
            if IS_DREAMOS:
                steps.append('apt-get update && (for _pk in %s; do apt-get install -y "$_pk" || true; done; (command -v pip3 >/dev/null 2>&1 && pip3 install %s) || true)' % (pkg_str, pip_str))
            else:
                steps.append('opkg update && (for _pk in %s; do opkg install "$_pk" || true; done; (command -v pip3 >/dev/null 2>&1 && pip3 install %s) || true)' % (pkg_str, pip_str))

    if "pkg_fix" in flags:
        if IS_DREAMOS:
            steps.append('dpkg --configure -a && apt-get -f install -y')
            if matched_pkg and is_safe_pkg_name(matched_pkg):
                steps.append('apt-get install --reinstall -y "%s" || true' % matched_pkg)
        else:
            steps.append('opkg configure || true')
            if matched_pkg and is_safe_pkg_name(matched_pkg):
                steps.append('opkg install --force-reinstall "%s" || true' % matched_pkg)

    if "reinstall" in flags:
        if cat_match:
            cmd_install = cat_match.get("cmd_dpkg") if IS_DREAMOS else cat_match.get("cmd_opkg")
            if cmd_install:
                steps.append('echo "[mizou1984 Doctor] Reinstalling latest official %s..."' % to_e2_str(cat_match.get("name", name)))
                steps.append(cmd_install)
        elif matched_pkg and is_safe_pkg_name(matched_pkg):
            if IS_DREAMOS:
                steps.append('apt-get update && apt-get install --reinstall -y "%s"' % matched_pkg)
            else:
                steps.append('opkg update && opkg install --force-reinstall "%s"' % matched_pkg)
        elif path and is_safe_plugin_dir(path):
            pkg_guess = "enigma2-plugin-extensions-%s" % re.sub(r"[^a-z0-9.-]", "", name.lower())
            if IS_DREAMOS:
                steps.append('(dpkg --configure -a; apt-get -f install -y; apt-get install --reinstall -y "%s") || true' % pkg_guess)
            else:
                steps.append('(opkg configure; opkg update && opkg install --force-reinstall "%s") || true' % pkg_guess)

    steps.append('echo "[mizou1984 Doctor] Repair completed for %s!"' % name)
    return "; ".join(steps)


def build_repair_all_cmd(items):
    targets = [it for it in items if it.get("status") != "healthy"]
    if not targets:
        return 'echo "[mizou1984 Doctor] All plugins are healthy!"'
    cmds = [
        'echo "============================================================"',
        'echo "[mizou1984 Doctor] Running Full Auto-Repair for %d plugin(s)..."' % len(targets),
        'echo "============================================================"',
        'dpkg --configure -a && apt-get -f install -y || true' if IS_DREAMOS else 'opkg configure || true',
    ]
    for it in targets:
        cmds.append(build_plugin_repair_cmd(it))
    cmds.append('echo "[mizou1984 Doctor] ALL REPAIRS FINISHED! Restart Enigma2 GUI if prompted."')
    return "; ".join(cmds)


# ================= DEEP ORPHAN CLEANER (SURGICAL FLASH RECOVERY) =================
KEEP_LOCALE_BASES = set(["ar", "en", "fr", "c", "posix", "default"])

ORPHAN_CONFIG_REGISTRY = [
    ("/etc/enigma2/xstreamity", ["xstreamity"]),
    ("/etc/enigma2/jediplaylists", ["jedimakerxtream", "jedi"]),
    ("/etc/enigma2/e2m3u2bouquet", ["e2m3u2bouquet"]),
    ("/etc/enigma2/xklass", ["xklass"]),
    ("/etc/enigma2/estalker", ["estalker"]),
    ("/etc/enigma2/bouquetmakerxtream", ["bouquetmakerxtream"]),
    ("/etc/enigma2/epgimport", ["epgimport"]),
    ("/etc/enigma2/subssupport", ["subssupport", "subsupport"]),
    ("/etc/enigma2/foreca", ["foreca"]),
    ("/etc/enigma2/xtraEvent", ["xtraevent"]),
    ("/etc/enigma2/footonsat", ["footonsat"]),
    ("/etc/enigma2/vavoo", ["vavoo"]),
    ("/etc/enigma2/XCplugin", ["xcplugin"]),
    ("/etc/enigma2/freeserver", ["freeserver"]),
    ("/etc/enigma2/IPtoSAT", ["iptosat"]),
    ("/etc/enigma2/skyrecorder", ["skyrecorder"]),
    ("/etc/enigma2/MultiStalkerPro.json", ["multistalker"]),
    ("/etc/enigma2/ajpanel_backup", ["ajpanel"]),
    ("/etc/enigma2/E2iPlayer", ["iptvplayer", "e2iplayer"]),
    ("/etc/enigma2/hbbtv", ["hbbtv"]),
]


def _is_kept_locale(name):
    low = to_e2_str(name).strip().lower()
    if not low:
        return True
    if low in KEEP_LOCALE_BASES:
        return True
    if low.startswith("ar_") or low.startswith("en_") or low.startswith("fr_") or low.startswith("ar-") or low.startswith("en-") or low.startswith("fr-"):
        return True
    return False


def _calc_path_bytes(path):
    total = 0
    try:
        if os.path.islink(path):
            return 0
        if os.path.isfile(path):
            return os.path.getsize(path)
        for root, _dirs, files in os.walk(path):
            for fn in files:
                fp = os.path.join(root, fn)
                try:
                    if not os.path.islink(fp):
                        total += os.path.getsize(fp)
                except Exception:
                    pass
    except Exception:
        pass
    return total


def _parse_lamedb_active_refs():
    active_exact = set()
    active_quads = set()
    active_names = set()
    ref_re = re.compile(r"([0-9A-Fa-f]+:[0-9A-Fa-f]+:[0-9A-Fa-f]+:[0-9A-Fa-f]+:[0-9A-Fa-f]+:[0-9A-Fa-f]+:[0-9A-Fa-f]+:[0-9A-Fa-f]+:[0-9A-Fa-f]+:[0-9A-Fa-f]+)")

    # 1. Parse lamedb5 (compact single-line format: s:SID:NS:TSID:ONID:TYPE:...)
    lamedb5 = "/etc/enigma2/lamedb5"
    if os.path.isfile(lamedb5):
        try:
            with open(lamedb5, "rb") as f:
                for raw in f:
                    ln = raw.decode("utf-8", "ignore").strip()
                    if ln.startswith("s:"):
                        head = ln[2:].split(",", 1)[0]
                        parts = head.split(":")
                        if len(parts) >= 5:
                            try:
                                sid = "%X" % int(parts[0], 16)
                                ns = "%X" % int(parts[1], 16)
                                tsid = "%X" % int(parts[2], 16)
                                onid = "%X" % int(parts[3], 16)
                                stype = "%X" % int(parts[4])
                                active_exact.add("1_0_%s_%s_%s_%s_%s_0_0_0" % (stype, sid, tsid, onid, ns))
                                active_quads.add("%s_%s_%s_%s" % (sid, tsid, onid, ns))
                            except Exception:
                                pass
        except Exception:
            pass

    # 2. Parse classic lamedb (v4 format under 'services' section)
    lamedb = "/etc/enigma2/lamedb"
    if os.path.isfile(lamedb):
        try:
            in_services = False
            with open(lamedb, "rb") as f:
                lines = f.read().decode("utf-8", "ignore").splitlines()
            i = 0
            n = len(lines)
            while i < n:
                ln = lines[i].strip()
                if ln == "services":
                    in_services = True
                    i += 1
                    continue
                if in_services:
                    if ln == "end":
                        break
                    parts = ln.split(":")
                    if len(parts) >= 5 and len(parts[0]) == 4:
                        try:
                            sid = "%X" % int(parts[0], 16)
                            ns = "%X" % int(parts[1], 16)
                            tsid = "%X" % int(parts[2], 16)
                            onid = "%X" % int(parts[3], 16)
                            stype = "%X" % int(parts[4])
                            active_exact.add("1_0_%s_%s_%s_%s_%s_0_0_0" % (stype, sid, tsid, onid, ns))
                            active_quads.add("%s_%s_%s_%s" % (sid, tsid, onid, ns))
                        except Exception:
                            pass
                        if i + 1 < n:
                            cname = re.sub(r"[^a-z0-9]", "", lines[i + 1].strip().lower())
                            if cname:
                                active_names.add(cname)
                        i += 3
                        continue
                i += 1
        except Exception:
            pass

    # 3. Parse user bouquets (*.tv / *.radio) so IPTV/custom refs are also protected
    if os.path.isdir("/etc/enigma2"):
        try:
            for fn in os.listdir("/etc/enigma2"):
                if fn.endswith(".tv") or fn.endswith(".radio"):
                    fp = os.path.join("/etc/enigma2", fn)
                    try:
                        with open(fp, "rb") as f:
                            txt = f.read().decode("utf-8", "ignore")
                        for m in ref_re.finditer(txt):
                            rparts = m.group(1).upper().split(":")
                            if len(rparts) >= 10:
                                srp = "_".join(rparts[:10])
                                active_exact.add(srp)
                                active_quads.add("%s_%s_%s_%s" % (rparts[3], rparts[4], rparts[5], rparts[6]))
                    except Exception:
                        pass
        except Exception:
            pass

    return active_exact, active_quads, active_names


def scan_deep_orphan_cleaner():
    results = []

    # 1. Unused Language Locales (Keep ONLY Arabic, English & French)
    locale_targets = []
    locale_bytes = 0
    locale_roots = ["/usr/share/enigma2/po", "/usr/share/locale"]
    for pbase in ("/usr/lib/enigma2/python/Plugins/Extensions", "/usr/lib/enigma2/python/Plugins/SystemPlugins"):
        if os.path.isdir(pbase):
            try:
                for entry in os.listdir(pbase):
                    loc_d = os.path.join(pbase, entry, "locale")
                    if os.path.isdir(loc_d):
                        locale_roots.append(loc_d)
            except Exception:
                pass
    for lroot in locale_roots:
        if not os.path.isdir(lroot):
            continue
        try:
            for lang_dir in os.listdir(lroot):
                if _is_kept_locale(lang_dir):
                    continue
                full_p = os.path.join(lroot, lang_dir)
                if os.path.isdir(full_p) and not os.path.islink(full_p):
                    sz = _calc_path_bytes(full_p)
                    if sz > 0:
                        locale_targets.append(full_p)
                        locale_bytes += sz
        except Exception:
            pass
    results.append({
        "key": "unused_locales",
        "tag": "[LOCALES]",
        "title": "Unused Language Packs (Keep AR / EN / FR only)",
        "count": len(locale_targets),
        "bytes": locale_bytes,
        "mb": locale_bytes / (1024.0 * 1024.0),
        "targets": locale_targets,
        "sample": ", ".join([os.path.basename(p) for p in locale_targets[:8]]) or "None detected",
        "desc": "Safely deletes unused Enigma2 & plugin translation folders (DE, IT, PL, RU, NL, etc.) while strictly protecting Arabic (ar), English (en), and French (fr).",
    })

    # 2. Orphan Picons (Missing from lamedb / lamedb5 / Bouquets)
    picon_targets = []
    picon_bytes = 0
    active_exact, active_quads, _active_names = _parse_lamedb_active_refs()
    picon_skip_note = ""
    srp_file_re = re.compile(r"^1_0_[0-9A-F]+_([0-9A-F]+)_([0-9A-F]+)_([0-9A-F]+)_([0-9A-F]+)_0_0_0\.png$", re.I)
    if len(active_quads) < 20:
        picon_skip_note = "Safety Guard: lamedb has <20 services — skipped to protect picons."
    else:
        for pdir in ("/usr/share/enigma2/picon", "/picon", "/media/hdd/picon", "/media/usb/picon"):
            if not os.path.isdir(pdir):
                continue
            try:
                for fn in os.listdir(pdir):
                    m = srp_file_re.match(fn)
                    if not m:
                        continue
                    stem = fn[:-4].upper()
                    quad = "%s_%s_%s_%s" % (m.group(1).upper(), m.group(2).upper(), m.group(3).upper(), m.group(4).upper())
                    if stem not in active_exact and quad not in active_quads:
                        fp = os.path.join(pdir, fn)
                        try:
                            sz = os.path.getsize(fp)
                            picon_targets.append(fp)
                            picon_bytes += sz
                        except Exception:
                            pass
            except Exception:
                pass
    results.append({
        "key": "orphan_picons",
        "tag": "[PICONS]",
        "title": "Orphan Picons (Channels removed from lamedb)",
        "count": len(picon_targets),
        "bytes": picon_bytes,
        "mb": picon_bytes / (1024.0 * 1024.0),
        "targets": picon_targets,
        "sample": picon_skip_note if picon_skip_note else (", ".join([os.path.basename(p) for p in picon_targets[:4]]) or "All picons match active channels"),
        "desc": "Cross-checks SRP picon files against /etc/enigma2/lamedb, lamedb5 & bouquets and removes only dead channel picons (SNP name picons are kept safe).",
    })

    # 3. Stale XtraEvent Posters / Backdrops / Banners (> 14 days or in Flash/tmp)
    xtra_targets = []
    xtra_bytes = 0
    cutoff = time.time() - (14 * 86400)
    xtra_dirs = [
        ("/tmp/xtraEvent", True),
        ("/usr/share/enigma2/xtraEvent", True),
        ("/media/hdd/xtraEvent", False),
        ("/media/usb/xtraEvent", False),
        ("/media/mmc/xtraEvent", False),
    ]
    for base_d, force_flash in xtra_dirs:
        if not os.path.isdir(base_d):
            continue
        try:
            for root, _dirs, files in os.walk(base_d):
                for fn in files:
                    low = fn.lower()
                    if not (low.endswith(".jpg") or low.endswith(".jpeg") or low.endswith(".png") or low.endswith(".json")):
                        continue
                    fp = os.path.join(root, fn)
                    try:
                        st = os.stat(fp)
                        if force_flash or st.st_mtime < cutoff:
                            xtra_targets.append(fp)
                            xtra_bytes += st.st_size
                    except Exception:
                        pass
        except Exception:
            pass
    results.append({
        "key": "xtraevent_cache",
        "tag": "[XTRAEVENT]",
        "title": "Old XtraEvent Posters & Backdrops (>14d / Flash)",
        "count": len(xtra_targets),
        "bytes": xtra_bytes,
        "mb": xtra_bytes / (1024.0 * 1024.0),
        "targets": xtra_targets,
        "sample": "%d stale poster/backdrop files found" % len(xtra_targets) if xtra_targets else "No stale XtraEvent cache found",
        "desc": "Purges expired XtraEvent poster/backdrop/banner images older than 14 days and any posters bloating internal Flash (/usr/share/enigma2/xtraEvent or /tmp).",
    })

    # 4. Leftover Config Folders from Deleted Plugins + Package Cache
    cfg_targets = []
    cfg_bytes = 0
    installed_low = set()
    for pbase in ("/usr/lib/enigma2/python/Plugins/Extensions", "/usr/lib/enigma2/python/Plugins/SystemPlugins"):
        if os.path.isdir(pbase):
            try:
                for entry in os.listdir(pbase):
                    installed_low.add(entry.lower())
            except Exception:
                pass
    for cfg_path, req_keys in ORPHAN_CONFIG_REGISTRY:
        if not os.path.exists(cfg_path):
            continue
        still_installed = False
        for rk in req_keys:
            for inst in installed_low:
                if rk in inst:
                    still_installed = True
                    break
            if still_installed:
                break
        if not still_installed:
            sz = _calc_path_bytes(cfg_path)
            cfg_targets.append(cfg_path)
            cfg_bytes += sz

    # Also include opkg cache & temp packages
    for extra_dir in ("/var/cache/opkg", "/var/lib/opkg/tmp"):
        if os.path.isdir(extra_dir):
            try:
                for fn in os.listdir(extra_dir):
                    fp = os.path.join(extra_dir, fn)
                    cfg_targets.append(fp)
                    cfg_bytes += _calc_path_bytes(fp)
            except Exception:
                pass
    if os.path.isdir("/tmp"):
        try:
            for fn in os.listdir("/tmp"):
                if fn.endswith((".ipk", ".deb", ".tar.gz", ".tgz")):
                    fp = os.path.join("/tmp", fn)
                    cfg_targets.append(fp)
                    cfg_bytes += _calc_path_bytes(fp)
        except Exception:
            pass

    results.append({
        "key": "orphan_configs",
        "tag": "[CONFIGS]",
        "title": "Deleted Plugin Leftovers & Package Cache",
        "count": len(cfg_targets),
        "bytes": cfg_bytes,
        "mb": cfg_bytes / (1024.0 * 1024.0),
        "targets": cfg_targets,
        "sample": ", ".join([os.path.basename(p) for p in cfg_targets[:6]]) or "No leftover configs found",
        "desc": "Removes leftover config directories in /etc/enigma2 belonging to plugins no longer installed, plus /var/cache/opkg & temp packages (active plugins & latest crash logs are untouched).",
    })

    return results


def build_orphan_clean_cmd(items_to_clean):
    paths = []
    for it in items_to_clean:
        for p in it.get("targets", []):
            if p and p.startswith("/") and ".." not in p and p not in ("/", "/etc", "/etc/enigma2", "/usr", "/usr/share", "/usr/share/enigma2", "/media"):
                paths.append(p)
    if not paths:
        return 'echo "[mizou1984 Cleaner] Nothing to clean — Flash is already spotless!"'
    try:
        with open("/tmp/mizou1984_clean_targets.json", "w") as f:
            json.dump(paths, f)
    except Exception:
        return 'echo "[mizou1984 Cleaner] Unable to write target list to /tmp."'
    py_bin = "python3" if sys.version_info[0] >= 3 else "python"
    script_body = (
        "import os, json, shutil\n"
        "targets = json.load(open('/tmp/mizou1984_clean_targets.json'))\n"
        "removed = 0\n"
        "freed = 0\n"
        "for p in targets:\n"
        "    try:\n"
        "        if not os.path.exists(p): continue\n"
        "        if os.path.isdir(p) and not os.path.islink(p):\n"
        "            for r, _d, fs in os.walk(p):\n"
        "                for fn in fs:\n"
        "                    try: freed += os.path.getsize(os.path.join(r, fn))\n"
        "                    except Exception: pass\n"
        "            shutil.rmtree(p, True)\n"
        "            removed += 1\n"
        "        else:\n"
        "            try: freed += os.path.getsize(p)\n"
        "            except Exception: pass\n"
        "            os.remove(p)\n"
        "            removed += 1\n"
        "    except Exception as e:\n"
        "        print('[Skip]', p, e)\n"
        "print('[mizou1984 Surgical Cleaner] Removed %d items — Freed %.2f MB!' % (removed, freed / (1024.0 * 1024.0)))\n"
    )
    try:
        with open("/tmp/mizou1984_surgical_clean.py", "w") as f:
            f.write(script_body)
    except Exception:
        return 'echo "[mizou1984 Cleaner] Unable to write cleaner helper."'
    return (
        'echo "============================================================"; '
        'echo "[mizou1984] Deep Orphan Cleaner — Surgical Flash Recovery"; '
        'echo "============================================================"; '
        'echo "[Before] Internal Flash:"; df -h / | tail -n 1; '
        '%s /tmp/mizou1984_surgical_clean.py; '
        'rm -f /tmp/mizou1984_surgical_clean.py /tmp/mizou1984_clean_targets.json; '
        'sync; '
        'echo "------------------------------------------------------------"; '
        'echo "[After] Internal Flash:"; df -h / | tail -n 1; '
        'echo "[mizou1984] Surgical Flash Recovery Complete!"'
    ) % py_bin


# ================= AI CRASH LOG DOCTOR (GREEN / BLUE SCREEN ANALYZER) =================
def discover_crash_logs():
    found = []
    seen = set()
    search_dirs = ("/home/root/logs", "/media/hdd", "/media/hdd/logs", "/media/usb", "/tmp")
    for d in search_dirs:
        if not os.path.isdir(d):
            continue
        try:
            for fn in os.listdir(d):
                low = fn.lower()
                if ("enigma2_crash" in low or "dvbapp2_crash" in low or low.startswith("crash")) and low.endswith(".log"):
                    fp = os.path.join(d, fn)
                    real_p = os.path.realpath(fp)
                    if real_p in seen:
                        continue
                    seen.add(real_p)
                    try:
                        st = os.stat(fp)
                        found.append((st.st_mtime, fp, fn, max(1, int(st.st_size // 1024))))
                    except Exception:
                        pass
        except Exception:
            pass
    found.sort(key=lambda x: x[0], reverse=True)
    return found[:12]


def analyze_crash_log_file(fp, fn, mtime, size_kb, lang="en"):
    mtime_str = time.strftime("%Y-%m-%d %H:%M", time.localtime(mtime)) if mtime else ""
    try:
        with open(fp, "rb") as f:
            raw = f.read()[-49152:].decode("utf-8", "ignore")
    except Exception:
        raw = ""

    lines = raw.splitlines()
    # Extract active skin from crash log header
    active_skin = ""
    m_skin = re.search(r"config\.skin\.primary_skin\s*=\s*([^\s/]+)/", raw)
    if m_skin:
        active_skin = m_skin.group(1).strip()

    # Extract last exception line
    tech_error = ""
    for ln in reversed(lines):
        s = ln.strip()
        if s and any(k in s for k in ("Error:", "Exception:", "SkinError", "No module named", "SyntaxError", "ImportError", "AttributeError", "KeyError", "TypeError", "ValueError", "OSError", "MemoryError", "No space left", "Segmentation fault", "SIGSEGV", "ParseError")):
            tech_error = s[:140]
            break

    # Extract culprit plugin folder from traceback (last non-core plugin frame)
    culprit_plugin = ""
    culprit_scope = "Extensions"
    for m in re.finditer(r"Plugins/(Extensions|SystemPlugins)/([A-Za-z0-9._-]+)", raw):
        cand = m.group(2)
        if cand and cand != "Mizou1984Store":
            culprit_scope = m.group(1)
            culprit_plugin = cand

    # 1. Check Flash Full (ENOSPC)
    if "No space left on device" in raw or "ENOSPC" in raw:
        summary = (
            "الذاكرة الداخلية (الفلاش) ممتلئة بالكامل مما أدى لانهيار النظام. شغّل المنظّف الجراحي العميق فوراً لاستعادة المساحة."
            if lang == "ar"
            else "Internal Flash memory is 100% full, causing Enigma2 to crash. Run Deep Orphan Cleaner immediately to reclaim Flash space."
        )
        return {
            "filepath": fp, "filename": fn, "mtime_str": mtime_str, "size_kb": size_kb,
            "crash_type": "flash_full", "severity": "CRITICAL",
            "culprit": "Internal Flash Full (0 MB)", "culprit_path": "/",
            "summary": summary, "tech_error": tech_error or "OSError: [Errno 28] No space left on device",
            "fix_label": "Open Deep Orphan Cleaner (Free Flash Space)",
            "fix_action": "open_cleaner", "fix_target": "/",
        }

    # 2. Check Missing Python Module / Shared Library
    m_mod = re.search(r"No module named ['\"]?([A-Za-z0-9_.-]+)['\"]?", raw)
    if m_mod:
        mod_root = m_mod.group(1).split(".")[0]
        pkg_name = MODULE_TO_PKG.get(mod_root, mod_root.lower().replace("_", "-"))
        summary = (
            "المكتبة البرمجية '%s' ناقصة على الجهاز (مطلوبة لتشغيل الإضافة %s). اضغط OK لتثبيت المكتبة الناقصة تلقائياً."
            % (mod_root, culprit_plugin or "المسببة للعطل")
            if lang == "ar"
            else "Missing Python library '%s' required by %s. Press OK to automatically install the missing package (python3-%s)."
            % (mod_root, culprit_plugin or "Enigma2 plugin", pkg_name)
        )
        return {
            "filepath": fp, "filename": fn, "mtime_str": mtime_str, "size_kb": size_kb,
            "crash_type": "missing_module", "severity": "HIGH",
            "culprit": "Missing Library: %s" % mod_root, "culprit_path": pkg_name,
            "summary": summary, "tech_error": tech_error or ("ModuleNotFoundError: No module named '%s'" % mod_root),
            "fix_label": "Install Missing Library (python3-%s)" % pkg_name,
            "fix_action": "install_module", "fix_target": pkg_name,
        }

    # 3. Check Skin Crash (SkinError / missing component / broken skin.xml)
    m_skin_path = re.search(r"/usr/share/enigma2/([A-Za-z0-9._-]+)/skin[^\s]*\.xml", raw)
    is_skin_crash = (
        "SkinError" in raw
        or "was not found in skin of screen" in raw
        or ("skin.py" in raw and ("ParseError" in raw or "pixmap" in raw.lower() or "KeyError" in raw))
        or bool(m_skin_path)
    )
    if is_skin_crash:
        skin_name = (m_skin_path.group(1) if m_skin_path else active_skin) or "Active Custom Skin"
        summary = (
            "السكين '%s' غير متوافق أو ينقصه عنصر/ملف في skin.xml مما سبب الشاشة الخضراء/الزرقاء. اضغط OK للعودة الآمنة للسكين الافتراضي."
            % skin_name
            if lang == "ar"
            else "Skin '%s' caused a Green/Blue Screen due to an incompatible or missing widget/pixmap in skin.xml. Press OK to safely reset to the default image skin."
            % skin_name
        )
        return {
            "filepath": fp, "filename": fn, "mtime_str": mtime_str, "size_kb": size_kb,
            "crash_type": "skin", "severity": "CRITICAL",
            "culprit": "Skin: %s" % skin_name, "culprit_path": "/usr/share/enigma2/" + skin_name,
            "summary": summary, "tech_error": tech_error or "skin.SkinError: Incompatible skin element",
            "fix_label": "Reset to Default Safe Skin (Backup settings)",
            "fix_action": "reset_skin", "fix_target": skin_name,
        }

    # 4. Check Crashing Plugin
    if culprit_plugin:
        p_path = "/usr/lib/enigma2/python/Plugins/%s/%s" % (culprit_scope, culprit_plugin)
        is_pyc_err = "Bad magic number" in raw or "magic number" in raw.lower()
        if is_pyc_err:
            summary = (
                "الإضافة '%s' تحتوي على ملفات Python قديمة غير متوافقة مع نسخة بايثون الحالية. اضغط OK لتنظيف الكاش أو تعطيل الإضافة بأمان."
                % culprit_plugin
                if lang == "ar"
                else "Plugin '%s' has incompatible compiled .pyc files for this Python version. Press OK to purge stale .pyc bytecode or safely disable the plugin."
                % culprit_plugin
            )
            fix_act = "clean_pyc"
            fix_lbl = "Purge Stale .pyc / Disable %s" % culprit_plugin
        else:
            summary = (
                "الإضافة '%s' تسببت في انهيار الواجهة (الشاشة الخضراء/الزرقاء) بسبب خطأ برمجي. اضغط OK لتعطيل الإضافة بأمان أو حذفها."
                % culprit_plugin
                if lang == "ar"
                else "Plugin '%s' crashed Enigma2 GUI (%s). Press OK to safely disable this plugin (reversible) or uninstall it."
                % (culprit_plugin, tech_error[:60] if tech_error else "runtime error")
            )
            fix_act = "disable_plugin"
            fix_lbl = "Safely Disable Plugin: %s" % culprit_plugin
        return {
            "filepath": fp, "filename": fn, "mtime_str": mtime_str, "size_kb": size_kb,
            "crash_type": "plugin", "severity": "HIGH",
            "culprit": "Plugin: %s" % culprit_plugin, "culprit_path": p_path,
            "summary": summary, "tech_error": tech_error or "Unhandled exception in plugin",
            "fix_label": fix_lbl, "fix_action": fix_act, "fix_target": p_path,
        }

    # 5. Check Out of Memory (OOM)
    if "MemoryError" in raw or "Cannot allocate memory" in raw or "Out of memory" in raw:
        summary = (
            "نفدت ذاكرة الرام (RAM) أثناء تشغيل الإضافات أو البث. اضغط OK لتشغيل مسرّع الرام وتنظيف الكاش فوراً."
            if lang == "ar"
            else "Receiver ran out of RAM during playback or plugin load. Press OK to free memory with RAM & Cache Booster."
        )
        return {
            "filepath": fp, "filename": fn, "mtime_str": mtime_str, "size_kb": size_kb,
            "crash_type": "memory", "severity": "HIGH",
            "culprit": "RAM Exhausted (OOM)", "culprit_path": "/proc/sys/vm/drop_caches",
            "summary": summary, "tech_error": tech_error or "MemoryError: Out of RAM",
            "fix_label": "Run RAM & Cache Booster Now",
            "fix_action": "ram_boost", "fix_target": "",
        }

    # 6. Check Corrupted XML / JSON / Timers
    if "ParseError" in raw or "JSONDecodeError" in raw or "timers.xml" in raw:
        summary = (
            "تم اكتشاف ملف إعدادات أو XML/JSON تالف سبب توقف الواجهة. اضغط OK لنسخ الإعدادات احتياطياً وتنظيف الكاش المؤقت."
            if lang == "ar"
            else "A corrupted XML/JSON config file triggered a GUI crash. Press OK to clean temporary caches and check system packages."
        )
        return {
            "filepath": fp, "filename": fn, "mtime_str": mtime_str, "size_kb": size_kb,
            "crash_type": "config", "severity": "MEDIUM",
            "culprit": "Corrupted Config / XML", "culprit_path": "/etc/enigma2",
            "summary": summary, "tech_error": tech_error or "XML/JSON ParseError",
            "fix_label": "Clean Temp Cache & Repair Packages",
            "fix_action": "repair_pkg", "fix_target": "",
        }

    # 7. General System / Binary Crash (SIGSEGV etc.)
    summary = (
        "انهيار عام في نواة Enigma2 (غالباً بسبب تعارض سكين أو مكتبة نظام). يمكنك فحص السكين أو تشغيل تحديث إصلاح الحزم."
        if lang == "ar"
        else "General Enigma2 core crash detected (often caused by driver/skin/package conflict). Press OK for safe recovery options."
    )
    return {
        "filepath": fp, "filename": fn, "mtime_str": mtime_str, "size_kb": size_kb,
        "crash_type": "system", "severity": "MEDIUM",
        "culprit": "Enigma2 Core / Driver", "culprit_path": fp,
        "summary": summary, "tech_error": tech_error or "System crash / SIGSEGV",
        "fix_label": "Run System Package Repair / Reset Skin",
        "fix_action": "repair_pkg", "fix_target": active_skin,
    }


def build_crash_fix_cmd(action_kind, target):
    if action_kind == "reset_skin":
        return (
            'echo "[mizou1984 Crash Doctor] Backing up /etc/enigma2/settings..."; '
            'cp -f /etc/enigma2/settings /etc/enigma2/settings.mizou_bak 2>/dev/null || true; '
            'grep -v -F "config.skin.primary_skin=" /etc/enigma2/settings > /tmp/mizou_settings.tmp && mv -f /tmp/mizou_settings.tmp /etc/enigma2/settings; '
            'sync; echo "[mizou1984 Crash Doctor] Reset to Default Safe Skin DONE! Restart Enigma2 GUI from MENU to apply."'
        )
    if action_kind == "disable_plugin" and is_safe_plugin_dir(target):
        dst = target.rstrip("/") + ".disabled_by_mizou"
        return (
            'echo "[mizou1984 Crash Doctor] Safely disabling crashing plugin..."; '
            'if [ -d "%s" ]; then rm -rf "%s" 2>/dev/null || true; mv "%s" "%s" && echo "[mizou1984 Crash Doctor] Disabled -> %s (Reversible!)"; '
            'else echo "[mizou1984 Crash Doctor] Plugin folder already disabled or removed."; fi'
        ) % (target, dst, target, dst, dst)
    if action_kind == "remove_plugin" and is_safe_plugin_dir(target):
        return (
            'echo "[mizou1984 Crash Doctor] Removing crashing plugin folder..."; '
            'rm -rf "%s" && echo "[mizou1984 Crash Doctor] Removed %s cleanly."'
        ) % (target, target)
    if action_kind == "clean_pyc" and is_safe_plugin_dir(target):
        py_bin = "python3" if sys.version_info[0] >= 3 else "python"
        return (
            'echo "[mizou1984 Crash Doctor] Purging stale .pyc bytecode..."; '
            'find "%s" -name "*.pyc" -delete 2>/dev/null || true; '
            'find "%s" -name "*.pyo" -delete 2>/dev/null || true; '
            'find "%s" -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true; '
            '(%s -m compileall -q "%s" 2>/dev/null || true); '
            'echo "[mizou1984 Crash Doctor] Bytecode recompiled cleanly!"'
        ) % (target, target, target, py_bin, target)
    if action_kind == "install_module" and is_safe_pkg_name(target):
        py_pref = "python3" if sys.version_info[0] >= 3 else "python"
        pip_name = "python-dateutil" if target == "dateutil" else target
        if IS_DREAMOS:
            return 'apt-get update && (apt-get install -y "%s-%s" || apt-get install -y "%s" || (command -v pip3 >/dev/null 2>&1 && pip3 install "%s"))' % (py_pref, target, target, pip_name)
        return 'opkg update && (opkg install "%s-%s" || opkg install "%s" || (command -v pip3 >/dev/null 2>&1 && pip3 install "%s"))' % (py_pref, target, target, pip_name)
    if IS_DREAMOS:
        return 'dpkg --configure -a && apt-get -f install -y && echo "[mizou1984 Crash Doctor] System package check complete!"'
    return 'opkg configure && opkg update && echo "[mizou1984 Crash Doctor] System package check complete!"'


def format_update_message(lang, remote_ver, notes_list):
    lines = [tr_text(lang, "upd_avail") % remote_ver, ""]
    clean_notes = []
    if isinstance(notes_list, list):
        for item in notes_list[:6]:
            txt = to_e2_str(item).strip()
            if txt:
                if not txt.startswith("-"):
                    txt = "- " + txt
                clean_notes.append(txt)
    if clean_notes:
        lines.append(tr_text(lang, "whats_new") % remote_ver)
        lines.extend(clean_notes)
        lines.append("")
    lines.append(tr_text(lang, "upd_ask"))
    return "\n".join(lines)


def fetch_url_raw(url, timeout=9):
    if not url:
        return None
    try:
        req = Request(
            url,
            headers={
                "User-Agent": "Mozilla/5.0 (X11; Linux x86_64) mizou1984-e2-store/" + PLUGIN_VERSION,
                "Cache-Control": "no-cache",
            },
        )
        ctx = None
        if hasattr(ssl, "_create_unverified_context"):
            ctx = ssl._create_unverified_context()
        if ctx is not None:
            resp = urlopen(req, timeout=timeout, context=ctx)
        else:
            resp = urlopen(req, timeout=timeout)
        raw = resp.read()
        if isinstance(raw, bytes):
            return raw.decode("utf-8", "ignore")
        return str(raw)
    except Exception:
        return None


def fetch_remote_text(url, timeout=4):
    if not url:
        return None
    sep = "&" if "?" in url else "?"
    nocache_url = "%s%st=%d" % (url, sep, int(time.time()))
    data = fetch_url_raw(nocache_url, timeout=timeout)
    return data.strip() if data is not None else None


def detect_box_info():
    box = ""
    brand = ""
    try:
        if os.path.exists("/proc/stb/info/vumodel"):
            v = open("/proc/stb/info/vumodel", "r").read().strip().lower()
            if v:
                box = v if v.startswith("vu") else ("vu" + v)
                brand = "vuplus"
    except Exception:
        pass
    if not box:
        for p in ("/proc/stb/info/boxtype", "/proc/stb/info/model", "/etc/hostname"):
            try:
                if os.path.exists(p):
                    v = open(p, "r").read().strip().lower()
                    if v and v not in ("localhost", "enigma2", "none"):
                        box = v
                        break
            except Exception:
                pass
    if not brand and box:
        if box.startswith("vu") or "duo" in box or "uno" in box or "solo" in box or "ultimo" in box:
            brand = "vuplus"
        elif "novaler" in box or "multibox" in box:
            brand = "novaler"
        elif "zgemma" in box or re.match(r"^h[0-9]", box):
            brand = "zgemma"
        elif "sf8008" in box or "sfx" in box or "octagon" in box:
            brand = "octagon"
        elif box.startswith("gb") or "gigablue" in box:
            brand = "gigablue"
        elif box.startswith("dm") or "dream" in box:
            brand = "dreambox"
        elif "ustym" in box or "uclan" in box:
            brand = "uclan"
        elif "pulse" in box or "abcom" in box:
            brand = "abcom"
        elif "qviart" in box or "dual" in box:
            brand = "qviart"
        elif "edision" in box or "osmini" in box or "osmio" in box:
            brand = "edision"
    return (box, brand)


LIVE_IMAGE_IDS = set([
    "image-openatv",
    "image-openpli",
    "image-openbh",
    "image-blackhole",
    "image-egami",
    "image-openvix",
    "image-openspa",
    "image-pure2",
    "image-openhdf",
    "image-opendroid",
    "image-hdsatelit",
    "image-hyperion",
    "image-teamblue",
    "image-satdreamgr",
    "image-dreamelite",
    "image-openvision",
    "image-novaler",
    "image-newnigma2",
    "image-areadeltasat",
    "image-corvoboys",
    "image-nonsolosat",
    "image-cobralibero",
    "image-satlodge",
    "image-defineos",
    "image-neutrino",
])

INTERACTIVE_BACKUP_IDS = set([
    "backup-all-in-one-now",
    "backup-full-image-now",
    "backup-channels-now",
    "backup-emus-subs-now",
    "backup-restore-now",
    "backup-jakitaki-pack-hub",
    "backup-pavel-ciefp-hub",
])

INTERACTIVE_AUTO_PICON_IDS = set([
    "skyblue-auto-picons",
])

AUTO_PICON_STUDIO_ITEM = {
    "id": "skyblue-auto-picons",
    "name": "SkyBlue Auto-Picon Studio (By Receiver Satellites)",
    "developer": "mizou1984 / picons.xyz / PanelAIO",
    "category": "picons_feeds",
    "version": "6.3.0",
    "size": "Smart Auto",
    "py": ["2.7", "3.9", "3.10", "3.11", "3.12", "3.13", "3.14"],
    "arch": ["all"],
    "images": "all",
    "description": "Scans your receiver lamedb & satellites.xml, detects your installed satellites (13.0E, 19.2E, 7.0W, 26.0E...), and fetches 220x132 PNG picons from picons/picons GitHub + PanelAIO with smart crisp badge fallback!",
    "cmd_opkg": "echo SkyBlue Auto-Picon Studio",
    "cmd_dpkg": "echo SkyBlue Auto-Picon Studio",
    "restart": False,
}

_OPENSPA_TREE_CACHE = None
_LIVE_VER_CACHE = {}
_LIVE_VER_CACHE_LOADED = False
_LIVE_VER_LOCK = threading.Lock()
LIVE_VER_CACHE_FILE = "/tmp/mizou1984_live_ver_cache.json"
LIVE_VER_CACHE_TTL = 21600.0
_SYS_STAT_CACHE = {"flash": (0.0, None), "ram": (0.0, None)}
_SYS_STAT_TTL = 15.0


def _load_live_ver_disk_cache():
    global _LIVE_VER_CACHE_LOADED
    with _LIVE_VER_LOCK:
        if _LIVE_VER_CACHE_LOADED:
            return
        _LIVE_VER_CACHE_LOADED = True
        try:
            if os.path.exists(LIVE_VER_CACHE_FILE):
                with open(LIVE_VER_CACHE_FILE, "r") as f:
                    data = json.load(f)
                if isinstance(data, dict):
                    now = time.time()
                    if (now - float(data.get("ts", 0))) < LIVE_VER_CACHE_TTL:
                        vers = data.get("versions", {})
                        if isinstance(vers, dict):
                            for k, v in vers.items():
                                _LIVE_VER_CACHE[to_e2_str(k)] = to_e2_str(v) if v else None
        except Exception:
            pass


def _save_live_ver_disk_cache():
    try:
        with _LIVE_VER_LOCK:
            payload = {"ts": int(time.time()), "versions": dict(_LIVE_VER_CACHE)}
        tmp_f = LIVE_VER_CACHE_FILE + ".tmp"
        with open(tmp_f, "w") as f:
            json.dump(payload, f)
        try:
            os.rename(tmp_f, LIVE_VER_CACHE_FILE)
        except Exception:
            pass
    except Exception:
        pass


def _ver_sort_key(v):
    nums = re.findall(r"[0-9]+", str(v))
    return tuple([int(x) for x in nums]) if nums else (0,)


def _pin_my_box(items, my_box, my_brand):
    if not items:
        return items
    pinned = []
    rest = []
    b_low = (my_box or "").lower()
    br_low = (my_brand or "").lower()
    b_short = b_low[2:] if b_low.startswith("vu") else b_low
    for it in items:
        k = (it.get("key") or "").lower()
        lbl = (it.get("label") or "").lower()
        k_clean = re.sub(r"[^a-z0-9]", "", k)
        l_clean = re.sub(r"[^a-z0-9]", "", lbl)
        is_match = False
        if b_low and (k == b_low or k_clean == b_low or (b_short and len(b_short) >= 4 and (b_short in k_clean or b_short in l_clean))):
            is_match = True
        elif br_low and (k == br_low or br_low in k_clean or (br_low == "vuplus" and ("vu+" in lbl or "vuplus" in k_clean))):
            is_match = True
        if is_match:
            cp = dict(it)
            if not cp["label"].startswith("* "):
                cp["label"] = "* [MY BOX] " + cp["label"]
            pinned.append(cp)
        else:
            rest.append(it)
    return pinned + rest


def fetch_image_step1(image_id):
    my_box, my_brand = detect_box_info()
    global _OPENSPA_TREE_CACHE

    if image_id == "image-openatv":
        html = fetch_url_raw("https://images.mynonpublic.com/openatv/8.0/", timeout=10)
        if not html:
            html = fetch_url_raw("https://images.mynonpublic.com/openatv/7.6/", timeout=10) or ""
        boxes = sorted(set(re.findall(r"[?&]open=([a-zA-Z0-9_-]+)", html)))
        items = [{"label": b, "key": b, "extra": ""} for b in boxes]
        return ("image_boxes", _pin_my_box(items, my_box, ""), "OpenATV 8.0 / 8.1 — Select Receiver (%d)" % len(items))

    if image_id == "image-egami":
        root = fetch_url_raw("https://image.egami-image.com/", timeout=8) or ""
        vers = sorted(set(re.findall(r"image\.egami-image\.com/([0-9]+\.[0-9]+)/", root)), key=_ver_sort_key, reverse=True)
        latest_ver = vers[0] if vers else "11.0"
        html = fetch_url_raw("https://image.egami-image.com/%s/" % latest_ver, timeout=10) or ""
        boxes = sorted(set(re.findall(r"index\.php\?open=([a-zA-Z0-9_-]+)", html)))
        items = [{"label": b, "key": b, "extra": latest_ver} for b in boxes]
        return ("image_boxes", _pin_my_box(items, my_box, ""), "EGAMI %s — Select Receiver (%d)" % (latest_ver, len(items)))

    if image_id == "image-openvix":
        html = fetch_url_raw("https://www.openvix.co.uk/openvix-builds/", timeout=10) or ""
        raw_dirs = re.findall(r'''href=["']([a-zA-Z0-9._-]+/)["']''', html)
        skip = set(["Bootloaders/", "Softcams/", "icons/"])
        boxes = sorted(set([d.strip("/") for d in raw_dirs if d not in skip and not d.startswith(".")]))
        items = [{"label": b, "key": b, "extra": ""} for b in boxes]
        return ("image_boxes", _pin_my_box(items, my_box, ""), "OpenViX Live — Select Receiver (%d)" % len(items))

    if image_id == "image-openhdf":
        html = fetch_url_raw("https://v75.hdfreaks.cc/menu.html", timeout=10) or ""
        raw_b = re.findall(r'''href=["']([a-zA-Z0-9_-]+)["']''', html)
        boxes = sorted(set([b for b in raw_b if b not in ("index",) and not b.endswith(".php")]))
        items = [{"label": b, "key": b, "extra": "7.5"} for b in boxes]
        return ("image_boxes", _pin_my_box(items, my_box, ""), "OpenHDF 7.5 — Select Receiver (%d)" % len(items))

    if image_id == "image-openpli":
        html = fetch_url_raw("https://openpli.org/download/", timeout=10) or ""
        brands = sorted(set(re.findall(r'''href=["']/download/([a-zA-Z0-9_-]+)/["']''', html)))
        items = [{"label": b.upper(), "key": b, "extra": ""} for b in brands]
        return ("image_brands", _pin_my_box(items, "", my_brand), "OpenPLi 9.2 — Select Brand (%d)" % len(items))

    if image_id == "image-openbh":
        root = fetch_url_raw("https://images.openbh.net/", timeout=10) or ""
        vers = sorted(set(re.findall(r"\?b=([0-9]+\.[0-9]+(?:\.[0-9]+)?)", root)), key=_ver_sort_key, reverse=True)
        latest_ver = vers[0] if vers else "6.0"
        html = fetch_url_raw("https://images.openbh.net/?b=%s" % latest_ver, timeout=10) or ""
        brands = sorted(set(re.findall(r"\?b=%s(?:%%2F|/)([a-zA-Z0-9_-]+)" % re.escape(latest_ver), html)))
        items = [{"label": b.upper(), "key": b, "extra": latest_ver} for b in brands]
        return ("image_brands", _pin_my_box(items, "", my_brand), "OpenBH %s — Select Brand (%d)" % (latest_ver, len(items)))

    if image_id == "image-blackhole":
        root = fetch_url_raw("https://images.openbh.net/", timeout=10) or ""
        vers = sorted(set(re.findall(r"\?b=([0-9]+\.[0-9]+(?:\.[0-9]+)?)", root)), key=_ver_sort_key, reverse=True)
        latest_ver = vers[0] if vers else "6.0"
        html = fetch_url_raw("https://images.openbh.net/?b=%s%%2Fvuplus" % latest_ver, timeout=10) or ""
        boxes = sorted(set(re.findall(r"\?b=%s(?:%%2F|/)vuplus(?:%%2F|/)([a-zA-Z0-9_-]+)" % re.escape(latest_ver), html)))
        items = [{"label": b, "key": b, "extra": latest_ver + "|vuplus"} for b in boxes]
        return ("image_boxes", _pin_my_box(items, my_box, ""), "BlackHole / OpenBH %s Vu+ (%d)" % (latest_ver, len(items)))

    if image_id == "image-openspa":
        if _OPENSPA_TREE_CACHE is None:
            raw = fetch_url_raw("https://openspa.webhop.info/scan.php", timeout=12)
            if raw:
                try:
                    _OPENSPA_TREE_CACHE = json.loads(raw)
                except Exception:
                    _OPENSPA_TREE_CACHE = None
        brands = []
        if isinstance(_OPENSPA_TREE_CACHE, dict):
            for node in _OPENSPA_TREE_CACHE.get("items", []):
                if node.get("type") == "folder":
                    brands.append({"label": to_e2_str(node.get("name", "")), "key": to_e2_str(node.get("name", "")), "extra": node})
        return ("image_brands", _pin_my_box(brands, "", my_brand), "OpenSPA Live — Select Brand (%d)" % len(brands))

    if image_id == "image-pure2":
        root = fetch_url_raw("https://www.pur-e2.club/OU/images/index.php", timeout=10) or ""
        vers = sorted(set(re.findall(r"dir=([0-9]+\.[0-9]+)/", root)), key=_ver_sort_key, reverse=True)
        latest_ver = vers[0] if vers else "7.6"
        html = fetch_url_raw("https://www.pur-e2.club/OU/images/index.php?dir=%s/" % latest_ver, timeout=10) or ""
        brands = sorted(set(re.findall(r"dir=%s/([a-zA-Z0-9_-]+)" % re.escape(latest_ver), html)))
        items = [{"label": b.upper(), "key": b, "extra": latest_ver} for b in brands]
        return ("image_brands", _pin_my_box(items, "", my_brand), "PurE2 %s — Select Brand (%d)" % (latest_ver, len(items)))

    if image_id == "image-opendroid":
        root = fetch_url_raw("https://opendroid.org/", timeout=10) or ""
        vers = sorted(set(re.findall(r'''href=["']([0-9]+\.[0-9]+(?:\.[0-9]+)?)["']''', root)), key=_ver_sort_key, reverse=True)
        latest_ver = vers[0] if vers else "8.1.2"
        html = fetch_url_raw("https://opendroid.org/%s/" % latest_ver, timeout=10) or ""
        raw_links = re.findall(r'''href=["']([^"']+)["']''', html)
        brands = []
        seen = set()
        for l in raw_links:
            if l.startswith("http") or "." in l or l.startswith("/") or l.startswith("?"):
                continue
            if l not in seen:
                seen.add(l)
                brands.append({"label": l, "key": l, "extra": latest_ver})
        return ("image_brands", _pin_my_box(brands, "", my_brand), "OpenDroid %s — Select Brand (%d)" % (latest_ver, len(brands)))

    if image_id == "image-hdsatelit":
        html = fetch_url_raw("https://stb.hdsatelit.com/en/receptoare/", timeout=12) or ""
        rows = re.findall(r"<tr[^>]*>.*?</tr>", html, re.S)
        items = []
        seen = set()
        for r in rows:
            m = re.search(r'''href=["'](/en/receptoare/([a-z0-9-]+)/)["'][^>]*>([^<]+)<''', r)
            v = re.search(r'''data-eticheta="Version"[^>]*>(.*?)</td>''', r, re.S)
            if not m or not v:
                continue
            vtxt = re.sub(r"<[^>]+>", "", v.group(1)).strip()
            if not vtxt or not re.search(r"[0-9]+\.[0-9]+", vtxt):
                continue
            slug = m.group(2)
            if slug in seen:
                continue
            seen.add(slug)
            mfr = re.search(r'''data-eticheta="Manufacturer"[^>]*>([^<]+)<''', r)
            mfr_txt = (mfr.group(1).strip() + " ") if mfr else ""
            nice = (mfr_txt + m.group(3).strip()).strip()
            items.append({"label": "%s  [v%s]" % (nice, vtxt), "key": slug, "extra": vtxt})
        return ("image_boxes", _pin_my_box(items, my_box, my_brand), "HDSatelit Live — Select Receiver (%d)" % len(items))

    if image_id == "image-hyperion":
        html = fetch_url_raw("https://zukon.pl/app.php/downloadsystem", timeout=12) or ""
        cats = re.findall(r'''href=["'](/app\.php/downloadsystemcat\?id=([0-9]+))[^"']*["'][^>]*>([^<]+)<''', html)
        items = []
        seen = set()
        for _path, cid, title in cats:
            if cid in ("1", "2") or cid in seen:
                continue
            seen.add(cid)
            clean_title = title.strip()
            items.append({"label": clean_title, "key": clean_title, "extra": cid})
        return ("image_boxes", _pin_my_box(items, my_box, my_brand), "Hyperion zukonMOD — Select Receiver (%d)" % len(items))

    if image_id == "image-teamblue":
        html = fetch_url_raw("https://images.teamblue.tech/7.6-release/index.php", timeout=10) or ""
        boxes = sorted(set(re.findall(r"index\.php\?open=([a-zA-Z0-9_-]+)", html)))
        items = [{"label": b, "key": b, "extra": "7.6-release"} for b in boxes]
        return ("image_boxes", _pin_my_box(items, my_box, my_brand), "TeamBlue 7.6 — Select Receiver (%d)" % len(items))

    if image_id == "image-satdreamgr":
        html = fetch_url_raw("https://sgcpm.com/satdreamgr-images-8/", timeout=10) or ""
        raw_dirs = re.findall(r'''href=["']([a-z0-9_-]+)/["']''', html)
        skip = set(["icons", "cgi-bin"])
        brands = sorted(set([d for d in raw_dirs if d not in skip]))
        items = [{"label": b.upper(), "key": b, "extra": "8"} for b in brands]
        return ("image_brands", _pin_my_box(items, "", my_brand), "SatDreamGR 8 — Select Brand (%d)" % len(items))

    if image_id == "image-dreamelite":
        html = fetch_url_raw("https://images.dream-elite.net/DEP/index.php", timeout=10) or ""
        boxes = sorted(set(re.findall(r"dir=([A-Za-z0-9_-]+)/", html)))
        items = [{"label": b, "key": b, "extra": "DEP"} for b in boxes]
        return ("image_boxes", _pin_my_box(items, my_box, my_brand), "Dream-Elite 7.1 / DEP — Select Dreambox (%d)" % len(items))

    if image_id == "image-openvision":
        csv_txt = fetch_url_raw("https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/images-models.csv", timeout=10) or ""
        ov_boxes = set()
        if csv_txt:
            lines = csv_txt.splitlines()
            hdr = lines[0].split(",") if lines else []
            ov_idx = hdr.index("Open Vision") if "Open Vision" in hdr else -1
            if ov_idx >= 0:
                for row in lines[1:]:
                    cols = row.split(",")
                    if len(cols) > ov_idx and cols[ov_idx].strip():
                        ov_boxes.add(cols[ov_idx].strip())
        if not ov_boxes:
            ov_boxes = set([
                "sf8008", "vuzero4k", "vuuno4kse", "vuduo4kse", "vusolo4k", "vuultimo4k",
                "dm920", "dm900", "dm800se", "zgemmah9s", "zgemmah92s", "zgemmah11s",
                "gbue4k", "gbquad4k", "ustym4kpro", "novaler4k", "multibox", "osmini4k",
            ])
        items = [{"label": b, "key": b, "extra": "openvision"} for b in sorted(ov_boxes)]
        return ("image_boxes", _pin_my_box(items, my_box, my_brand), "OpenVision Live — Select Receiver (%d)" % len(items))

    if image_id in (
        "image-novaler",
        "image-areadeltasat",
        "image-corvoboys",
        "image-nonsolosat",
        "image-cobralibero",
        "image-satlodge",
        "image-defineos",
        "image-neutrino",
    ):
        nov_models = [
            ("novaler4kpro", "Novaler 4K PRO"),
            ("novaler4kse", "Novaler 4K SE"),
            ("novaler4k", "Novaler 4K"),
            ("multiboxpro", "Novaler Multibox PRO"),
            ("multiboxse", "Novaler Multibox SE"),
            ("multibox", "Novaler Multibox"),
        ]
        items = [{"label": "%s (%s)" % (lbl, slug), "key": slug, "extra": image_id} for slug, lbl in nov_models]
        title_map = {
            "image-novaler": "Novaler 4K Hub (40+ Builds & Backups)",
            "image-areadeltasat": "AreaDeltaSat 10.3",
            "image-corvoboys": "CorvoBoys 08 & Backups",
            "image-nonsolosat": "NonSoloSat 33 Py3 & Backups",
            "image-cobralibero": "CobraLiberoSat 9.0 & Backups",
            "image-satlodge": "SatLodge 9.0 Team Image",
            "image-defineos": "Define OS / Gazal / Densy Linux",
            "image-neutrino": "Neutrino / Tangos Linux TV",
        }
        return ("image_boxes", _pin_my_box(items, my_box, my_brand), "%s — Select Model (%d)" % (title_map.get(image_id, "Live Image"), len(items)))

    if image_id == "image-newnigma2":
        html = fetch_url_raw("http://feed.newnigma2.to/weekly/images/", timeout=10) or ""
        links = re.findall(r'''href=["']([^"']+\.(?:tar\.xz|zip|nfi))["']''', html)
        models = {}
        for fn in links:
            m = re.search(r"-(dream(?:one|two)|dm[0-9]+[a-z0-9]*)-", fn, re.I)
            mk = m.group(1).lower() if m else fn
            models.setdefault(mk, []).append(fn)
        items = [{"label": "%s (%d builds)" % (mk.upper(), len(flist)), "key": mk, "extra": "|".join(flist)} for mk, flist in sorted(models.items())]
        return ("image_boxes", _pin_my_box(items, my_box, my_brand), "Newnigma2 Weekly — Select Dreambox (%d)" % len(items))

    return ("image_boxes", [], "Official Images")


def fetch_image_boxes_for_brand(image_id, brand_item):
    my_box, _ = detect_box_info()
    bkey = brand_item["key"]
    extra = brand_item.get("extra", "")

    if image_id == "image-openpli":
        html = fetch_url_raw("https://openpli.org/download/%s/" % bkey, timeout=10) or ""
        models = sorted(set(re.findall(r'''href=["'](/download/%s/[^"'/]+)["']''' % re.escape(bkey), html)))
        items = []
        for m in models:
            slug = m.split("/")[-1]
            nice = url_unquote(slug.replace("+", " "))
            items.append({"label": nice, "key": slug, "extra": m})
        return ("image_boxes", _pin_my_box(items, my_box, ""), "OpenPLi — %s (%d)" % (bkey.upper(), len(items)))

    if image_id == "image-openbh":
        ver = extra or "6.0"
        html = fetch_url_raw("https://images.openbh.net/?b=%s%%2F%s" % (ver, bkey), timeout=10) or ""
        boxes = sorted(set(re.findall(r"\?b=%s(?:%%2F|/)%s(?:%%2F|/)([a-zA-Z0-9_-]+)" % (re.escape(ver), re.escape(bkey)), html)))
        items = [{"label": b, "key": b, "extra": ver + "|" + bkey} for b in boxes]
        return ("image_boxes", _pin_my_box(items, my_box, ""), "OpenBH %s — %s (%d)" % (ver, bkey.upper(), len(items)))

    if image_id == "image-openspa":
        items = []
        if isinstance(extra, dict):
            for node in extra.get("items", []):
                if node.get("type") == "folder":
                    items.append({"label": to_e2_str(node.get("name", "")), "key": to_e2_str(node.get("name", "")), "extra": node})
        return ("image_boxes", _pin_my_box(items, my_box, ""), "OpenSPA — %s (%d)" % (bkey, len(items)))

    if image_id == "image-pure2":
        ver = extra or "7.6"
        builds = fetch_image_builds("image-pure2", {"label": bkey, "key": bkey, "extra": ver})
        return ("image_builds", builds, "PurE2 %s — %s (%d)" % (ver, bkey.upper(), len(builds)))

    if image_id == "image-opendroid":
        ver = extra or "8.1.2"
        html = fetch_url_raw("https://opendroid.org/%s/%s/" % (ver, url_quote(bkey)), timeout=10) or ""
        boxes = sorted(set(re.findall(r"index\.php\?open=([a-zA-Z0-9_-]+)", html)))
        items = [{"label": b, "key": b, "extra": ver + "|" + bkey} for b in boxes]
        return ("image_boxes", _pin_my_box(items, my_box, ""), "OpenDroid %s — %s (%d)" % (ver, bkey, len(items)))

    if image_id == "image-satdreamgr":
        html = fetch_url_raw("https://sgcpm.com/satdreamgr-images-8/%s/" % bkey, timeout=10) or ""
        raw_dirs = re.findall(r'''href=["']([a-zA-Z0-9_-]+)/["']''', html)
        boxes = sorted(set([d for d in raw_dirs if not d.startswith(".")]))
        items = [{"label": b, "key": b, "extra": bkey} for b in boxes]
        return ("image_boxes", _pin_my_box(items, my_box, ""), "SatDreamGR 8 — %s (%d)" % (bkey.upper(), len(items)))

    return ("image_boxes", [], "Select Receiver")


def fetch_image_builds(image_id, box_item):
    bkey = box_item["key"]
    extra = box_item.get("extra", "")
    builds = []

    if image_id == "image-openatv":
        raw = fetch_url_raw("https://images.mynonpublic.com/openatv/json/%s" % bkey, timeout=10)
        if raw:
            try:
                data = json.loads(raw)
                ver_keys = sorted(data.keys(), key=lambda k: (0 if "EOL" in k else 1, _ver_sort_key(k)), reverse=True)
                for vk in ver_keys:
                    entry_map = data.get(vk)
                    if not isinstance(entry_map, dict):
                        continue
                    sorted_files = sorted(entry_map.values(), key=lambda x: x.get("date", 0) if isinstance(x, dict) else 0, reverse=True)
                    for f in sorted_files[:4]:
                        if not isinstance(f, dict) or not f.get("link"):
                            continue
                        fname = to_e2_str(f.get("name", f["link"].split("/")[-1]))
                        sz_mb = "%.1f MB" % (float(f.get("size", 0)) / 1048576.0) if f.get("size") else "Official ZIP"
                        builds.append({"filename": fname, "url": to_e2_str(f["link"]), "label": "[%s] %s (%s)" % (vk, fname, sz_mb), "size": sz_mb})
            except Exception:
                pass
        return builds[:20]

    if image_id == "image-openpli":
        path = extra if extra else ("/download/vuplus/" + bkey)
        html = fetch_url_raw("https://openpli.org" + path, timeout=10) or ""
        zips = re.findall(r'''(https?://downloads\.openpli\.org/[^\s"'<>]+\.zip)''', html)
        seen = set()
        for u in zips:
            if u not in seen:
                seen.add(u)
                fname = u.split("/")[-1]
                builds.append({"filename": fname, "url": u, "label": fname, "size": "Official ZIP"})
        return builds[:15]

    if image_id in ("image-openbh", "image-blackhole"):
        parts = extra.split("|") if "|" in str(extra) else ["6.0", "vuplus"]
        ver, brand = parts[0], parts[1]
        html = fetch_url_raw("https://images.openbh.net/?b=%s%%2F%s%%2F%s" % (ver, brand, bkey), timeout=10) or ""
        links = re.findall(r'''href=["'](/download\.php\?file=[^"']+\.zip)["']''', html)
        seen = set()
        for l in links:
            full = "https://images.openbh.net" + l
            if full not in seen:
                seen.add(full)
                fname = l.split("/")[-1]
                builds.append({"filename": fname, "url": full, "label": fname, "size": "Official ZIP"})
        return builds[:15]

    if image_id == "image-egami":
        ver = extra or "11.0"
        html = fetch_url_raw("https://image.egami-image.com/%s/index.php?open=%s" % (ver, bkey), timeout=10) or ""
        links = re.findall(r'''href=["']([^"']+\.zip)["']''', html)
        seen = set()
        for l in links:
            if "egami" not in l.lower():
                continue
            full = l if l.startswith("http") else ("https://image.egami-image.com/%s/%s" % (ver, l.lstrip("/")))
            if full not in seen:
                seen.add(full)
                fname = full.split("/")[-1]
                builds.append({"filename": fname, "url": full, "label": fname, "size": "Official ZIP"})
        return builds[:15]

    if image_id == "image-openvix":
        html = fetch_url_raw("https://www.openvix.co.uk/openvix-builds/%s/" % bkey, timeout=10) or ""
        links = re.findall(r'''href=["']([^"']+\.zip)["']''', html)
        for l in reversed(links):
            fname = l.split("/")[-1]
            full = l if l.startswith("http") else ("https://www.openvix.co.uk/openvix-builds/%s/%s" % (bkey, l.lstrip("/")))
            builds.append({"filename": fname, "url": full, "label": fname, "size": "Official ZIP"})
        return builds[:15]

    if image_id == "image-openhdf":
        html = fetch_url_raw("https://v75.hdfreaks.cc/%s/" % bkey, timeout=10) or ""
        links = re.findall(r'''href=["']([^"']+\.zip)["']''', html)
        for l in reversed(links):
            fname = l.split("/")[-1]
            full = l if l.startswith("http") else ("https://v75.hdfreaks.cc/%s/%s" % (bkey, l.lstrip("/")))
            builds.append({"filename": fname, "url": full, "label": fname, "size": "Official ZIP"})
        return builds[:15]

    if image_id == "image-openspa":
        if isinstance(extra, dict):
            files = [n for n in extra.get("items", []) if n.get("type") == "file" and str(n.get("name", "")).endswith(".zip")]
            files.sort(key=lambda x: str(x.get("name", "")), reverse=True)
            for f in files[:15]:
                fname = to_e2_str(f.get("name", ""))
                fpath = to_e2_str(f.get("path", ""))
                encoded = "/".join([url_quote(seg) for seg in fpath.split("/")])
                sz_mb = "%.1f MB" % (float(f.get("size", 0)) / 1048576.0) if f.get("size") else "Official ZIP"
                builds.append({"filename": fname, "url": "https://openspa.webhop.info/" + encoded, "label": "%s (%s)" % (fname, sz_mb), "size": sz_mb})
        return builds

    if image_id == "image-pure2":
        ver = extra or "7.6"
        html = fetch_url_raw("https://www.pur-e2.club/OU/images/index.php?dir=%s/%s/" % (ver, bkey), timeout=10) or ""
        fnames = re.findall(r'''file=([^"'&]+\.zip)''', html)
        seen = set()
        for fn in reversed(fnames):
            if fn not in seen:
                seen.add(fn)
                full = "https://www.pur-e2.club/OU/images/%s/%s/%s" % (ver, bkey, url_quote(fn))
                builds.append({"filename": fn, "url": full, "label": fn, "size": "Official ZIP"})
        return builds[:25]

    if image_id == "image-opendroid":
        parts = extra.split("|") if "|" in str(extra) else ["8.1.2", "Vu+"]
        ver, brand = parts[0], parts[1]
        html = fetch_url_raw("https://opendroid.org/%s/%s/index.php?open=%s" % (ver, url_quote(brand), bkey), timeout=10) or ""
        links = re.findall(r'''href=["']([^"']+\.zip)["']''', html)
        seen = set()
        for l in links:
            full = l if l.startswith("http") else ("https://opendroid.org/%s/%s/%s" % (ver, url_quote(brand), l.lstrip("/")))
            if full not in seen:
                seen.add(full)
                fname = full.split("/")[-1]
                builds.append({"filename": fname, "url": full, "label": fname, "size": "Official ZIP"})
        return builds[:15]

    if image_id == "image-hdsatelit":
        html = fetch_url_raw("https://stb.hdsatelit.com/en/receptoare/%s/" % bkey, timeout=12) or ""
        links = re.findall(r'''href=["'](/descarcari/[^"']+\.zip)["']''', html)
        seen = set()
        for l in links:
            full = "https://stb.hdsatelit.com" + l
            if full not in seen:
                seen.add(full)
                fname = l.split("/")[-1]
                builds.append({"filename": fname, "url": full, "label": fname, "size": "Official ZIP"})
        return builds[:15]

    if image_id == "image-hyperion":
        cid = str(extra or "3")
        html = fetch_url_raw("https://zukon.pl/app.php/downloadsystemcat?id=%s" % cid, timeout=12) or ""
        dl_ids = re.findall(r'''href=["'](/app\.php/downloadsystemdownload\?id=([0-9]+))[^"']*["']''', html)
        raw_zips = re.findall(r'''(hyperion-[^"'<\s]+\.zip)''', html, re.I)
        unique_zips = []
        for z in raw_zips:
            if not unique_zips or unique_zips[-1] != z:
                unique_zips.append(z)
        paired = []
        for idx, (_p, fid) in enumerate(dl_ids):
            fname = unique_zips[idx] if idx < len(unique_zips) else ("hyperion_zukonmod_%s.zip" % fid)
            full = "https://zukon.pl/app.php/downloadsystemdownload?id=%s" % fid
            paired.append({"filename": fname, "url": full, "label": fname, "size": "Official ZIP"})
        paired.reverse()
        return paired[:15]

    if image_id == "image-teamblue":
        rel = extra or "7.6-release"
        html = fetch_url_raw("https://images.teamblue.tech/%s/index.php?open=%s" % (rel, bkey), timeout=10) or ""
        links = re.findall(r'''href=["']([^"']+\.zip)["']''', html)
        seen = set()
        for l in links:
            full = l if l.startswith("http") else ("https://images.teamblue.tech/%s/%s" % (rel, l.lstrip("/")))
            if full not in seen:
                seen.add(full)
                fname = full.split("/")[-1]
                builds.append({"filename": fname, "url": full, "label": fname, "size": "Official ZIP"})
        return builds[:15]

    if image_id == "image-satdreamgr":
        brand = extra or "vu"
        html = fetch_url_raw("https://sgcpm.com/satdreamgr-images-8/%s/%s/" % (brand, bkey), timeout=10) or ""
        links = re.findall(r'''href=["']([^"']+\.zip)["']''', html)
        seen = set()
        for l in reversed(links):
            full = l if l.startswith("http") else ("https://sgcpm.com/satdreamgr-images-8/%s/%s/%s" % (brand, bkey, l.lstrip("/")))
            if full not in seen:
                seen.add(full)
                fname = full.split("/")[-1]
                builds.append({"filename": fname, "url": full, "label": fname, "size": "Official ZIP"})
        return builds[:15]

    if image_id == "image-dreamelite":
        html = fetch_url_raw("https://images.dream-elite.net/DEP/index.php?dir=%s/" % bkey, timeout=10) or ""
        matches = re.findall(r'''href=["'](/DEP/index\.php\?dir=[^"']+file=([^"'&]+\.(?:tar\.xz|zip)))["']''', html)
        seen = set()
        for rel_u, fn in reversed(matches):
            clean_u = rel_u.replace("&amp;", "&")
            full = "https://images.dream-elite.net" + clean_u
            if fn not in seen:
                seen.add(fn)
                sz = "Official TAR.XZ" if fn.endswith(".tar.xz") else "Official ZIP"
                builds.append({"filename": fn, "url": full, "label": fn, "size": sz})
        return builds[:15]

    if image_id == "image-openvision":
        raw = fetch_url_raw("https://images.openvision.dedyn.io/json/%s" % bkey, timeout=10)
        if raw:
            try:
                data = json.loads(raw)
                for cat, entry_map in data.items():
                    if not isinstance(entry_map, dict):
                        continue
                    for fn_k, f in list(entry_map.items())[:8]:
                        if not isinstance(f, dict) or not f.get("link"):
                            continue
                        link = to_e2_str(f["link"])
                        fname = to_e2_str(link.split("/")[-1])
                        builds.append({"filename": fname, "url": link, "label": "[%s] %s" % (to_e2_str(cat)[:28], fname), "size": "OpenVision ZIP"})
            except Exception:
                pass
        return builds[:24]

    if image_id in (
        "image-novaler",
        "image-areadeltasat",
        "image-corvoboys",
        "image-nonsolosat",
        "image-cobralibero",
        "image-satlodge",
        "image-defineos",
        "image-neutrino",
    ):
        raw = fetch_url_raw("https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/images/novaler/%s.json" % bkey, timeout=10)
        cat_filter_map = {
            "image-areadeltasat": ("areadeltasat",),
            "image-corvoboys": ("corvoboys",),
            "image-nonsolosat": ("nonsolosat",),
            "image-cobralibero": ("cobralibero",),
            "image-satlodge": ("satlodge",),
            "image-defineos": ("define",),
            "image-neutrino": ("neutrino",),
        }
        wanted = cat_filter_map.get(image_id)
        if raw:
            try:
                data = json.loads(raw)
                for cat, entry_map in sorted(data.items()):
                    if not isinstance(entry_map, dict):
                        continue
                    if wanted and not any(w in cat.lower() for w in wanted):
                        continue
                    for fn_k, f in entry_map.items():
                        if not isinstance(f, dict) or not f.get("link"):
                            continue
                        link = to_e2_str(f["link"])
                        fname = to_e2_str(f.get("name") or fn_k or link.split("/")[-1])
                        builds.append({"filename": fname, "url": link, "label": "[%s] %s" % (to_e2_str(cat), fname), "size": "Official ZIP"})
            except Exception:
                pass
        return builds[:60]

    if image_id == "image-newnigma2":
        flist = [x for x in str(extra or "").split("|") if x]
        if not flist:
            html = fetch_url_raw("http://feed.newnigma2.to/weekly/images/", timeout=10) or ""
            flist = [fn for fn in re.findall(r'''href=["']([^"']+\.(?:tar\.xz|zip|nfi))["']''', html) if bkey in fn.lower()]
        for fn in flist:
            sz = "DreamOS TAR.XZ" if fn.endswith(".tar.xz") else ("Dreambox NFI" if fn.endswith(".nfi") else "Official ZIP")
            builds.append({"filename": fn, "url": "http://feed.newnigma2.to/weekly/images/" + fn, "label": fn, "size": sz})
        return builds[:15]

    return builds


def get_free_flash_mb(path="/", force=False):
    now = time.time()
    if path == "/" and not force:
        cached_ts, cached_val = _SYS_STAT_CACHE.get("flash", (0.0, None))
        if cached_val is not None and (now - cached_ts) < _SYS_STAT_TTL:
            return cached_val
    candidates = []
    check_paths = [path]
    if path == "/" and os.path.isdir("/usr"):
        check_paths.append("/usr")
    for p in check_paths:
        try:
            st = os.statvfs(p)
            free_bytes = float(st.f_bavail) * float(st.f_frsize)
            candidates.append(round(free_bytes / (1024.0 * 1024.0), 1))
        except Exception:
            pass
    res = min(candidates) if candidates else None
    if path == "/":
        _SYS_STAT_CACHE["flash"] = (now, res)
    return res


def get_free_ram_mb(force=False):
    now = time.time()
    if not force:
        cached_ts, cached_val = _SYS_STAT_CACHE.get("ram", (0.0, None))
        if cached_val is not None and (now - cached_ts) < _SYS_STAT_TTL:
            return cached_val
    res = None
    try:
        info = {}
        with open("/proc/meminfo", "r") as f:
            for ln in f:
                parts = ln.split()
                if len(parts) >= 2:
                    key = parts[0].rstrip(":")
                    if key in ("MemAvailable", "MemFree", "Buffers", "Cached"):
                        info[key] = float(parts[1])
        if "MemAvailable" in info:
            res = round(info["MemAvailable"] / 1024.0, 1)
        elif "MemFree" in info:
            kb = info.get("MemFree", 0.0) + info.get("Buffers", 0.0) + info.get("Cached", 0.0)
            res = round(kb / 1024.0, 1)
    except Exception:
        pass
    _SYS_STAT_CACHE["ram"] = (now, res)
    return res


def _clean_live_version(raw_val):
    if not raw_val:
        return None
    v = to_e2_str(raw_val).strip().strip('"').strip("'").strip()
    if v.lower().startswith("v") and len(v) > 1 and v[1].isdigit():
        v = v[1:]
    if not v or len(v) > 24 or "<html" in v.lower() or "404" == v or "not found" in v.lower():
        return None
    if not re.match(r"^[0-9A-Za-z._+-]{1,24}$", v):
        return None
    if not any(ch.isdigit() for ch in v):
        return None
    return v


def resolve_live_version_url(plugin):
    cmd = str(plugin.get("cmd_opkg", "") or "") + " " + str(plugin.get("cmd_dpkg", "") or "")
    pid = str(plugin.get("id", "") or "").lower()
    urls = []

    if "islam-2412/IPKS" in cmd or "fury" in pid:
        urls.append(("text", "https://raw.githubusercontent.com/islam-2412/IPKS/main/fury/furyversion.txt"))
    if "mido00020/MohammedSkin" in cmd or "mohammedskin" in pid:
        urls.append(("text", "https://raw.githubusercontent.com/mido00020/MohammedSkin/main/version.txt"))
    if "biko-73/AjPanel" in cmd or "AMA-Team/AJPanel" in cmd or pid == "ajpanel":
        urls.append(("text", "https://raw.githubusercontent.com/AMA-Team/AJPanel/main/version"))
        urls.append(("text", "https://raw.githubusercontent.com/biko-73/AjPanel/main/version"))
    if "quran_mizouh" in cmd or pid == "quran-mizouh":
        urls.append(("json", "https://raw.githubusercontent.com/mizouh1984/quran_mizouh/main/version.json"))
    if "KravenHD/KravenHD" in cmd or pid == "kraven-hd":
        urls.append(("control", "https://raw.githubusercontent.com/KravenHD/KravenHD/master/CONTROL/control"))
    if "KravenHD/KravenFHD" in cmd or pid == "kraven-fhd":
        urls.append(("control", "https://raw.githubusercontent.com/KravenHD/KravenFHD/master/CONTROL/control"))
    if "ciefp/CiefpOscamEditor" in cmd or pid == "ciefp-oscam-editor":
        urls.append(("script", "https://raw.githubusercontent.com/ciefp/CiefpOscamEditor/main/installer.sh"))

    m = re.search(r'''(https://gitlab\.com/eliesat/extensions/-/raw/main/[^/\s"']+)/[^/\s"']+\.sh''', cmd)
    if m:
        urls.append(("text", m.group(1) + "/version"))
    m2 = re.search(r'''(https://gitlab\.com/eliesat/skins/-/raw/main/all/([^/\s"']+))/[^/\s"']+\.sh''', cmd)
    if m2:
        urls.append(("text", m2.group(1) + "/" + m2.group(2) + "/version"))
        urls.append(("text", m2.group(1) + "/version"))
    m3 = re.search(r'''(https://gitlab\.com/eliesat/(?:softcams|display|settings|scripts|drivers|systemplugins|images)/-/raw/main/[^/\s"']+)/[^/\s"']+\.sh''', cmd)
    if m3:
        urls.append(("text", m3.group(1) + "/version"))
    if "eliesat/eliesatpanel/-/raw/main/eliesatpanel.sh" in cmd:
        urls.append(("text", "https://gitlab.com/eliesat/eliesatpanel/-/raw/main/version.txt"))

    m_sh = re.search(r'''(https?://[^\s"'<>]+\.sh)''', cmd)
    if m_sh:
        sh_url = m_sh.group(1)
        if ("github.com/" in sh_url or "raw.githubusercontent.com/" in sh_url or "gitlab.com/" in sh_url):
            urls.append(("script", sh_url))

    return urls


def _parse_version_from_script(script_text):
    if not script_text:
        return None
    head = script_text[:10240]
    patterns = (
        r'''(?m)^\s*(?:version|VERSION|ver|VER|PACKAGE_VERSION|PLUGIN_VER|PKG_VER|rel|RELEASE)\s*=\s*["']?([^"'\s#;]+)["']?''',
        r'''(?i)(?:version|ver)[\s:=]+v?([0-9]+\.[0-9][0-9A-Za-z._-]*)''',
        r'''[_-]v?([0-9]+\.[0-9]+(?:\.[0-9A-Za-z-]+)?)(?:[-_](?:all|py3|py2|arm|mipsel|aarch64|r[0-9]+))?\.(?:ipk|deb|tar\.gz)''',
    )
    for pat in patterns:
        m = re.search(pat, head)
        if m:
            cleaned = _clean_live_version(m.group(1))
            if cleaned:
                return cleaned
    return None


def fetch_live_plugin_version(plugin):
    pid = plugin.get("id", "")
    _load_live_ver_disk_cache()
    with _LIVE_VER_LOCK:
        if pid in _LIVE_VER_CACHE:
            return _LIVE_VER_CACHE[pid]
    candidates = resolve_live_version_url(plugin)
    if not candidates:
        with _LIVE_VER_LOCK:
            _LIVE_VER_CACHE[pid] = None
        return None
    found = None
    for kind, vurl in candidates:
        txt = fetch_url_raw(vurl, timeout=3)
        if not txt:
            continue
        if kind == "text":
            lines = [ln.strip() for ln in txt.strip().splitlines() if ln.strip()]
            if lines:
                first = lines[0].split("#")[0].strip()
                if "=" in first:
                    first = first.split("=", 1)[1].strip()
                cleaned = _clean_live_version(first)
                if cleaned:
                    found = cleaned
                    break
        elif kind == "json":
            try:
                parsed = json.loads(txt)
                if isinstance(parsed, dict):
                    cleaned = _clean_live_version(parsed.get("version") or parsed.get("ver"))
                    if cleaned:
                        found = cleaned
                        break
            except Exception:
                pass
        elif kind == "control":
            m_ctrl = re.search(r"(?m)^Version:\s*(\S+)", txt)
            if m_ctrl:
                cleaned = _clean_live_version(m_ctrl.group(1))
                if cleaned:
                    found = cleaned
                    break
        elif kind == "script":
            cleaned = _parse_version_from_script(txt)
            if cleaned:
                found = cleaned
                break
    with _LIVE_VER_LOCK:
        _LIVE_VER_CACHE[pid] = found
    if found:
        _save_live_ver_disk_cache()
    return found


def register_installed_plugin(plugin_id):
    try:
        if not os.path.isdir(STATE_DIR):
            os.makedirs(STATE_DIR)
        existing = set()
        if os.path.exists(INSTALLED_FILE):
            with open(INSTALLED_FILE, "r") as f:
                for line in f:
                    line = line.strip()
                    if line:
                        existing.add(line)
        if plugin_id not in existing:
            with open(INSTALLED_FILE, "a") as f:
                f.write(plugin_id + "\n")
    except Exception:
        pass


# ==================== v6.0.0 LIVE COMPATIBILITY BADGE ENGINE ====================
_COMPAT_MATRIX_CACHE = {}
_LOCAL_VOTES_CACHE = {}


def detect_image_distro_id():
    if IS_DREAMOS:
        return "dreamos"
    for p in ("/etc/issue", "/etc/image-version"):
        if os.path.exists(p):
            try:
                txt = open(p, "r").read().lower()
                for key in ("openatv", "egami", "openpli", "openbh", "pure2", "openspa", "openvix", "satdreamgr", "openhdf", "opendroid", "hyperion", "vti"):
                    if key in txt:
                        return key
            except Exception:
                pass
    return "openatv"


def detect_cpu_arch_short():
    try:
        m = platform.machine().lower()
        if "aarch64" in m or "arm64" in m:
            return "aarch64"
        if "arm" in m:
            return "arm"
        if "mips" in m:
            return "mips"
    except Exception:
        pass
    return "arm"


BOX_IMAGE_ID = detect_image_distro_id()
BOX_ARCH_ID = detect_cpu_arch_short()
BOX_PY_MAJOR = "py3" if sys.version_info[0] >= 3 else "py2"
BOX_PY_SHORT = "Py%d.%d" % (sys.version_info[0], sys.version_info[1])
BOX_ARCH_SHORT = {"arm": "ARM", "aarch64": "ARM64", "mips": "MIPS"}.get(BOX_ARCH_ID, "ALL")


def load_compat_matrix():
    global _COMPAT_MATRIX_CACHE, _LOCAL_VOTES_CACHE
    try:
        if os.path.exists(COMPAT_CACHE_FILE):
            data = json.loads(open(COMPAT_CACHE_FILE, "r").read())
            if isinstance(data, dict) and isinstance(data.get("plugins"), dict):
                _COMPAT_MATRIX_CACHE = data["plugins"]
    except Exception:
        pass
    try:
        if os.path.exists(LOCAL_VOTES_FILE):
            v = json.loads(open(LOCAL_VOTES_FILE, "r").read())
            if isinstance(v, dict):
                _LOCAL_VOTES_CACHE = v
    except Exception:
        pass


def save_compat_matrix_raw(raw_json_text):
    global _COMPAT_MATRIX_CACHE
    try:
        data = json.loads(raw_json_text)
        if isinstance(data, dict) and isinstance(data.get("plugins"), dict):
            _COMPAT_MATRIX_CACHE = data["plugins"]
            ensure_state_dir()
            with open(COMPAT_CACHE_FILE, "w") as f:
                json.dump(data, f)
            return True
    except Exception:
        pass
    return False


def save_local_compat_vote(pid, works):
    if not pid:
        return
    entry = _LOCAL_VOTES_CACHE.get(pid, {"works": 0, "broken": 0, "image": BOX_IMAGE_ID})
    if works:
        entry["works"] = int(entry.get("works", 0)) + 1
    else:
        entry["broken"] = int(entry.get("broken", 0)) + 1
    entry["image"] = BOX_IMAGE_ID
    entry["last"] = "works" if works else "broken"
    _LOCAL_VOTES_CACHE[pid] = entry
    try:
        ensure_state_dir()
        with open(LOCAL_VOTES_FILE, "w") as f:
            json.dump(_LOCAL_VOTES_CACHE, f)
    except Exception:
        pass


def get_plugin_compat_info(plugin):
    pid = plugin.get("id", "")
    remote = _COMPAT_MATRIX_CACHE.get(pid, {})
    local = _LOCAL_VOTES_CACHE.get(pid, {})
    py_list = remote.get("py") or plugin.get("py") or ["py3", "py2"]
    arch_list = remote.get("arch") or plugin.get("arch") or ["all"]
    img_spec = remote.get("images") if "images" in remote else plugin.get("images", "all")

    works = int(remote.get("works", 0)) + int(local.get("works", 0))
    broken = int(remote.get("broken", 0)) + int(local.get("broken", 0))

    if isinstance(img_spec, list) and len(img_spec) == 1 and img_spec[0] == "dreamos" and not IS_DREAMOS:
        return ("DreamOS Only", "bad", works, broken)
    if isinstance(img_spec, list) and IS_DREAMOS and "dreamos" not in img_spec:
        return ("OE2.0 Only", "bad", works, broken)
    if BOX_PY_MAJOR not in py_list:
        req = "Py3 Only" if "py3" in py_list else "Py2 Only"
        return (req, "bad", works, broken)
    if "all" not in arch_list and BOX_ARCH_ID not in arch_list:
        return ("%s Only" % "/".join([a.upper() for a in arch_list]), "bad", works, broken)
    if broken >= 2 and broken > works:
        return ("%s/%s !" % (BOX_PY_SHORT, BOX_ARCH_SHORT), "warn", works, broken)
    return ("%s/%s OK" % (BOX_PY_SHORT, BOX_ARCH_SHORT), "ok", works, broken)


# ==================== v6.0.0 PURE-PYTHON ISO-18004 QR PNG GENERATOR ====================
_QR_VERSIONS_L = (
    (1, 21, 19, 7, 17, ()),
    (2, 25, 34, 10, 32, (18,)),
    (3, 29, 55, 15, 53, (22,)),
    (4, 33, 80, 20, 78, (26,)),
    (5, 37, 108, 26, 106, (30,)),
)
_QR_GF_EXP = [0] * 512
_QR_GF_LOG = [0] * 256
_qr_x = 1
for _qr_i in range(255):
    _QR_GF_EXP[_qr_i] = _qr_x
    _QR_GF_LOG[_qr_x] = _qr_i
    _qr_x <<= 1
    if _qr_x & 0x100:
        _qr_x ^= 0x11D
for _qr_i in range(255, 512):
    _QR_GF_EXP[_qr_i] = _QR_GF_EXP[_qr_i - 255]


def _qr_gf_mul(a, b):
    if a == 0 or b == 0:
        return 0
    return _QR_GF_EXP[_QR_GF_LOG[a] + _QR_GF_LOG[b]]


def _qr_rs_ecc(data, ec_len):
    poly = [1]
    for i in range(ec_len):
        nxt = [0] * (len(poly) + 1)
        root = _QR_GF_EXP[i]
        for j in range(len(poly)):
            nxt[j] ^= poly[j]
            nxt[j + 1] ^= _qr_gf_mul(poly[j], root)
        poly = nxt
    rem = [0] * ec_len
    for b in data:
        factor = b ^ rem[0]
        rem = rem[1:] + [0]
        if factor != 0:
            for i in range(ec_len):
                rem[i] ^= _qr_gf_mul(poly[i + 1], factor)
    return rem


def _qr_format_bits(mask):
    data5 = (1 << 3) | (mask & 7)
    rem = data5 << 10
    for i in range(14, 9, -1):
        if (rem >> i) & 1:
            rem ^= 0x537 << (i - 10)
    return ((data5 << 10) | rem) ^ 0x5412


def _qr_mask_cond(mask, r, c):
    if mask == 0:
        return (r + c) % 2 == 0
    if mask == 1:
        return r % 2 == 0
    if mask == 2:
        return c % 3 == 0
    if mask == 3:
        return (r + c) % 3 == 0
    if mask == 4:
        return ((r // 2) + (c // 3)) % 2 == 0
    if mask == 5:
        return ((r * c) % 2) + ((r * c) % 3) == 0
    if mask == 6:
        return (((r * c) % 2) + ((r * c) % 3)) % 2 == 0
    return (((r + c) % 2) + ((r * c) % 3)) % 2 == 0


def build_qr_matrix(text):
    raw = text.encode("utf-8") if not isinstance(text, bytes) else text
    raw_bytes = [ord(b) if isinstance(b, str) else b for b in raw]
    spec = _QR_VERSIONS_L[-1]
    for cand in _QR_VERSIONS_L:
        if len(raw_bytes) <= cand[4]:
            spec = cand
            break
    if len(raw_bytes) > spec[4]:
        raw_bytes = raw_bytes[:spec[4]]
    _ver, size, data_cw_len, ec_cw_len, _maxb, align_list = spec

    bits = []
    for val, blen in ((4, 4), (len(raw_bytes), 8)):
        for i in range(blen - 1, -1, -1):
            bits.append((val >> i) & 1)
    for b in raw_bytes:
        for i in range(7, -1, -1):
            bits.append((b >> i) & 1)
    max_bits = data_cw_len * 8
    for _ in range(min(4, max_bits - len(bits))):
        bits.append(0)
    while len(bits) % 8 != 0:
        bits.append(0)

    data_cw = []
    for i in range(0, len(bits), 8):
        v = 0
        for b in range(8):
            v = (v << 1) | bits[i + b]
        data_cw.append(v)
    pad = (0xEC, 0x11)
    pidx = 0
    while len(data_cw) < data_cw_len:
        data_cw.append(pad[pidx % 2])
        pidx += 1

    full_cw = data_cw + _qr_rs_ecc(data_cw, ec_cw_len)
    full_bits = []
    for cw in full_cw:
        for i in range(7, -1, -1):
            full_bits.append((cw >> i) & 1)

    grid = [[False] * size for _ in range(size)]
    is_func = [[False] * size for _ in range(size)]

    def set_fn(r, c, dark):
        if 0 <= r < size and 0 <= c < size:
            grid[r][c] = dark
            is_func[r][c] = True

    for tr, tc in ((0, 0), (0, size - 7), (size - 7, 0)):
        for dr in range(-1, 8):
            for dc in range(-1, 8):
                r, c = tr + dr, tc + dc
                if 0 <= r < size and 0 <= c < size:
                    in_outer = 0 <= dr <= 6 and 0 <= dc <= 6
                    is_border = dr in (0, 6) or dc in (0, 6)
                    is_center = 2 <= dr <= 4 and 2 <= dc <= 4
                    set_fn(r, c, in_outer and (is_border or is_center))

    for pos in align_list:
        for dr in range(-2, 3):
            for dc in range(-2, 3):
                set_fn(pos + dr, pos + dc, max(abs(dr), abs(dc)) != 1)

    for i in range(8, size - 8):
        set_fn(6, i, i % 2 == 0)
        set_fn(i, 6, i % 2 == 0)

    for i in range(9):
        if not is_func[8][i]:
            set_fn(8, i, False)
        if not is_func[i][8]:
            set_fn(i, 8, False)
    for i in range(size - 8, size):
        if not is_func[8][i]:
            set_fn(8, i, False)
        if not is_func[i][8]:
            set_fn(i, 8, False)
    set_fn(size - 8, 8, True)

    bidx = 0
    upward = True
    rcol = size - 1
    while rcol >= 1:
        if rcol == 6:
            rcol = 5
        for step in range(size):
            r = (size - 1 - step) if upward else step
            for dc in (0, -1):
                c = rcol + dc
                if not is_func[r][c]:
                    grid[r][c] = (full_bits[bidx] == 1) if bidx < len(full_bits) else False
                    bidx += 1
        upward = not upward
        rcol -= 2

    best_grid = None
    best_pen = 10**9
    for mask in range(8):
        cand = [
            [(not grid[r][c] if (not is_func[r][c] and _qr_mask_cond(mask, r, c)) else grid[r][c]) for c in range(size)]
            for r in range(size)
        ]
        fmt = _qr_format_bits(mask)
        for i in range(6):
            cand[8][i] = ((fmt >> (14 - i)) & 1) == 1
        cand[8][7] = ((fmt >> 8) & 1) == 1
        cand[8][8] = ((fmt >> 7) & 1) == 1
        cand[7][8] = ((fmt >> 6) & 1) == 1
        for i in range(6):
            cand[5 - i][8] = ((fmt >> (5 - i)) & 1) == 1
        for i in range(7):
            cand[size - 1 - i][8] = ((fmt >> (14 - i)) & 1) == 1
        cand[size - 8][8] = True
        for i in range(8):
            cand[8][size - 8 + i] = ((fmt >> (7 - i)) & 1) == 1

        pen = 0
        for r in range(size - 1):
            for c in range(size - 1):
                v = cand[r][c]
                if cand[r][c + 1] == v and cand[r + 1][c] == v and cand[r + 1][c + 1] == v:
                    pen += 3
        if pen < best_pen:
            best_pen = pen
            best_grid = cand
    return best_grid


def _png_chunk(tag, data):
    return struct.pack("!I", len(data)) + tag + data + struct.pack("!I", zlib.crc32(tag + data) & 0xFFFFFFFF)


def generate_qr_png(text, out_path=WEB_QR_PNG_PATH, target_px=260):
    try:
        mat = build_qr_matrix(text)
        n = len(mat)
        border = 3
        total_mods = n + (border * 2)
        scale = max(4, int(target_px // total_mods))
        img_px = total_mods * scale
        white_px = b"\xff\xff\xff"
        dark_px = b"\x0b\x11\x20"
        rows = []
        blank_row = b"\x00" + (white_px * img_px)
        for _ in range(border * scale):
            rows.append(blank_row)
        for r in range(n):
            line = [b"\x00", white_px * (border * scale)]
            for c in range(n):
                line.append((dark_px if mat[r][c] else white_px) * scale)
            line.append(white_px * (border * scale))
            packed_row = b"".join(line)
            for _ in range(scale):
                rows.append(packed_row)
        for _ in range(border * scale):
            rows.append(blank_row)
        raw_img = b"".join(rows)
        ihdr = struct.pack("!IIBBBBB", img_px, img_px, 8, 2, 0, 0, 0)
        png = (
            b"\x89PNG\r\n\x1a\n"
            + _png_chunk(b"IHDR", ihdr)
            + _png_chunk(b"IDAT", zlib.compress(raw_img, 6))
            + _png_chunk(b"IEND", b"")
        )
        with open(out_path, "wb") as f:
            f.write(png)
        return out_path
    except Exception:
        return None


# ==================== v6.1.2 GENUINE LCD4LINUX FRONT DISPLAY PRESETS ====================
def _detect_picon_path():
    for cand in (
        "/usr/share/enigma2/picon/",
        "/media/usb/picon/",
        "/media/hdd/picon/",
        "/picon/",
    ):
        if os.path.isdir(cand):
            return cand
    return "/usr/share/enigma2/picon/"


def detect_box_lcd_profile():
    box = ""
    for path in ("/proc/stb/info/vumodel", "/proc/stb/info/boxtype", "/proc/stb/info/model", "/etc/model"):
        if os.path.isfile(path):
            try:
                val = open(path, "r").read().strip().lower()
                if val and val not in ("unknown", "bm750"):
                    box = val
                    break
            except Exception:
                pass
    if not box:
        try:
            box = to_e2_str(detect_box_info()).lower()
        except Exception:
            box = ""
    if "ultimo4k" in box:
        return ("50", "800x480", 1.45)
    if "duo4k" in box:
        return ("50", "480x320", 1.0)
    if "uno4kse" in box or "solo4k" in box:
        return ("50", "400x240", 0.78)
    if "duo2" in box:
        return ("930", "400x240", 0.78)
    if any(k in box for k in ("dm900", "dm920", "dm7080", "gbquad", "gbue4k", "quad4k", "ue4k")):
        return ("50", "400x240", 0.78)
    if any(k in box for k in ("220", "sf4008", "mutant", "hd51", "ax51")):
        return ("50", "220x176", 0.56)
    return ("50", "480x320", 1.0)


def _scale_lcd_val(base_val, scale):
    return str(max(8, int(round(base_val * scale))))


LCD4LINUX_PRESETS = [
    (
        "full_color_picon",
        "01. Full Color Picon + Clock + Progress + SNR (Balanced)",
        "accent=cyan|picon=1|date=1|prog=1|progress=1|next=1|info=1|br=9|idle_br=3",
    ),
    (
        "cinema_clock",
        "02. Cinema Clean (Large Picon + Amber Clock + Now/Next)",
        "accent=gold|picon=1|date=0|prog=1|progress=1|next=1|info=0|br=8|idle_br=2",
    ),
    (
        "pro_telemetry",
        "03. Pro Telemetry (Picon + SNR/AGC Signal + CPU/Temp)",
        "accent=lightgreen|picon=1|date=1|prog=1|progress=1|next=0|info=1|br=10|idle_br=3",
    ),
    (
        "standby_clock",
        "04. Night Standby Clock (Dim Big Digital Clock + Weather)",
        "accent=tomato|picon=0|date=1|prog=0|progress=0|next=0|info=0|br=6|idle_br=2",
    ),
]


def render_lcd4linux_preset_config(preset_id):
    match = [p for p in LCD4LINUX_PRESETS if p[0] == preset_id]
    if not match:
        return (None, None)
    pid, title, spec = match[0]
    opts = {}
    for pair in spec.split("|"):
        if "=" in pair:
            k, v = pair.split("=", 1)
            opts[k] = v
    lcd_type, xml_res, sc = detect_box_lcd_profile()
    accent = opts.get("accent", "cyan")
    if accent not in ("cyan", "gold", "lightgreen", "tomato", "white"):
        accent = "cyan"
    show_picon = opts.get("picon", "1") == "1"
    show_date = opts.get("date", "1") == "1"
    show_prog = opts.get("prog", "1") == "1"
    show_progress = opts.get("progress", "1") == "1"
    show_next = opts.get("next", "0") == "1"
    show_info = opts.get("info", "0") == "1"
    br_on = opts.get("br", "9")
    br_idle = opts.get("idle_br", "3")
    picon_path = _detect_picon_path()
    picon_sz = _scale_lcd_val(182 if (show_picon and not show_info) else 166, sc)
    lines = [
        "# Applied by mizou1984 E2 Store v%s (%s | LCDType=%s | %s)" % (PLUGIN_VERSION, pid, lcd_type, xml_res),
        "config.Enable=true",
        "config.LCDType1=%s" % lcd_type,
        "config.LCDColor1=black",
        "config.LCDRotate1=0",
        "config.Helligkeit=%s" % br_on,
        "config.Night=%s" % br_idle,
        "config.WebIfType=0",
        "config.WebIfRefresh=3",
        "config.WebIfAllow=127. 192.168. 172. 10.",
        "config.xmlLCDType=%s" % xml_res,
        "config.xmlLCDColor=32",
        "config.xmlType01=true",
        "config.xmlType02=true",
        "config.xmlType03=true",
        "config.ScreenActive=1",
        "config.ScreenMax=1",
        "config.ScreenSwitch=2",
        "config.ScreenSwitchLCD=0",
        "config.Picon=%s" % ("1" if show_picon else "0"),
        "config.PiconLCD=1",
        "config.PiconPath=%s" % picon_path,
        "config.PiconSize=%s" % picon_sz,
        "config.PiconPos=%s" % _scale_lcd_val(10, sc),
        "config.PiconAlign=0",
        "config.PiconTransparenz=2",
        "config.Clock=1",
        "config.ClockLCD=1",
        "config.ClockType=%s" % ("112" if show_date else "12"),
        "config.ClockSize=%s" % _scale_lcd_val(48 if show_picon else 76, sc),
        "config.ClockPos=%s" % _scale_lcd_val(14 if show_picon else 54, sc),
        "config.ClockAlign=%s" % ("2" if show_picon else "1"),
        "config.ClockColor=%s" % accent,
        "config.ClockShadow=true",
        "config.Prog=%s" % ("1" if show_prog else "0"),
        "config.ProgLCD=1",
        "config.ProgType=1",
        "config.ProgSize=%s" % _scale_lcd_val(28, sc),
        "config.ProgLines=2",
        "config.ProgPos=%s" % _scale_lcd_val(186, sc),
        "config.ProgAlign=0",
        "config.ProgColor=white",
        "config.Progress=%s" % ("1" if show_progress else "0"),
        "config.ProgressLCD=1",
        "config.ProgressType=3",
        "config.ProgressSize=%s" % _scale_lcd_val(14, sc),
        "config.ProgressLen=95",
        "config.ProgressAlign=1",
        "config.ProgressPos=%s" % _scale_lcd_val(254, sc),
        "config.ProgressColor=%s" % accent,
        "config.ProgressColorText=white",
        "config.ProgressBorder=true",
        "config.ProgNext=%s" % ("1" if show_next else "0"),
        "config.ProgNextLCD=1",
        "config.ProgNextType=1",
        "config.ProgNextSize=%s" % _scale_lcd_val(22, sc),
        "config.ProgNextLines=1",
        "config.ProgNextPos=%s" % _scale_lcd_val(278, sc),
        "config.ProgNextAlign=0",
        "config.ProgNextColor=silver",
        "config.Info=%s" % ("1" if show_info else "0"),
        "config.InfoLCD=1",
        "config.InfoTuner=AB",
        "config.InfoCPU=P",
        "config.InfoSensor=T",
        "config.InfoSize=%s" % _scale_lcd_val(22, sc),
        "config.InfoPos=%s" % _scale_lcd_val(128, sc),
        "config.InfoAlign=2",
        "config.InfoColor=%s" % accent,
        "config.StandbyHelligkeit=%s" % br_idle,
        "config.StandbyClock=1",
        "config.StandbyClockLCD=1",
        "config.StandbyClockType=1123",
        "config.StandbyClockSize=%s" % _scale_lcd_val(76, sc),
        "config.StandbyClockPos=%s" % _scale_lcd_val(64, sc),
        "config.StandbyClockAlign=1",
        "config.StandbyClockColor=%s" % accent,
        "config.StandbyWetter=1",
        "config.StandbyWetterLCD=1",
        "config.StandbyWetterPos=%s" % _scale_lcd_val(200, sc),
        "config.StandbyWetterAlign=1",
        "config.StandbyWetterType=3",
    ]
    return (title, "\n".join(lines) + "\n")


def reload_lcd4linux_live():
    try:
        from Plugins.Extensions.LCD4linux import plugin as l4l_mod
        cfg_file = getattr(l4l_mod, "LCD4config", "/etc/enigma2/lcd4config")
        def_file = getattr(l4l_mod, "LCD4default", "")
        if hasattr(l4l_mod, "LCD4linux"):
            if def_file and os.path.isfile(def_file):
                l4l_mod.LCD4linux.loadFromFile(def_file)
            if os.path.isfile(cfg_file):
                l4l_mod.LCD4linux.loadFromFile(cfg_file)
            l4l_mod.LCD4linux.load()
            try:
                if str(l4l_mod.LCD4linux.LCDType1.value)[0] == "5" and hasattr(l4l_mod, "xmlSkin") and hasattr(l4l_mod, "xmlWrite"):
                    if l4l_mod.xmlSkin():
                        try:
                            from Components.config import configfile
                            configfile.save()
                        except Exception:
                            pass
                        l4l_mod.xmlWrite()
                        return "reloaded_skin"
            except Exception:
                pass
            return "reloaded"
    except Exception:
        pass
    return "disk_only"


def apply_lcd4linux_preset_local(preset_id):
    title, body = render_lcd4linux_preset_config(preset_id)
    if not body:
        return (False, "Unknown Lcd4linux preset.")
    cfg_path = "/etc/enigma2/lcd4config"
    try:
        if os.path.exists(cfg_path):
            bak = "%s.bak.%d" % (cfg_path, int(time.time()))
            with open(cfg_path, "rb") as rf, open(bak, "wb") as wf:
                wf.write(rf.read())
        with open(cfg_path, "w") as f:
            f.write(body)
        status = reload_lcd4linux_live()
        if status == "reloaded_skin":
            return (True, "Applied %s + enabled Box-Skin-LCD (restart Enigma2 GUI once to show on front screen)." % title)
        if status == "reloaded":
            return (True, "Applied %s & reloaded live into LCD4linux!" % title)
        return (True, "Applied %s to /etc/enigma2/lcd4config (backup saved)." % title)
    except Exception as e:
        return (False, "Could not write /etc/enigma2/lcd4config: %s" % str(e))


def build_lcd4linux_preset_cmd(preset_id):
    title, body = render_lcd4linux_preset_config(preset_id)
    if not body:
        return 'echo "[mizou1984] Unknown Lcd4linux preset."'
    lcd_type, xml_res, _sc = detect_box_lcd_profile()
    py_bin = "python3" if sys.version_info[0] >= 3 else "python"
    deps_list = (
        "python3-dateutil python3-pillow python3-six python3-simplejson"
        if sys.version_info[0] >= 3
        else "python-dateutil python-imaging python-six python-simplejson"
    )
    if IS_DREAMOS:
        install_cmd = "apt-get update && apt-get install -y enigma2-plugin-extensions-lcd4linux"
        dep_cmd = 'apt-get update >/dev/null 2>&1 || true; for pkg in %s; do apt-get install -y "$pkg" || true; done' % deps_list
    else:
        install_cmd = "opkg update && opkg install enigma2-plugin-extensions-lcd4linux"
        dep_cmd = 'opkg update >/dev/null 2>&1 || true; for pkg in %s; do opkg install "$pkg" || true; done' % deps_list
    escaped_body = body.replace("'", "")
    return (
        'echo "============================================================"; '
        'echo "[mizou1984] Lcd4linux Front-Panel Setup: %s"; '
        'echo "[DETECTED LCD] LCDType1=%s  |  Resolution=%s (32-bit Color)"; '
        'echo "============================================================"; '
        'if [ ! -d /usr/lib/enigma2/python/Plugins/Extensions/LCD4linux ]; then '
        'echo "[1/3] Installing Lcd4linux..."; %s || true; '
        'else echo "[1/3] Lcd4linux plugin folder already installed."; fi; '
        'echo "[2/3] Checking Python dependencies (dateutil, pillow, six)..."; '
        'if ! %s -c "import dateutil, PIL, six" 2>/dev/null; then '
        'echo "[2/3] Installing missing runtime dependencies (%s)..."; '
        '%s; '
        'if ! %s -c "import dateutil" 2>/dev/null && command -v pip3 >/dev/null 2>&1; then pip3 install --no-input python-dateutil || true; fi; '
        'fi; '
        'if %s -c "import dateutil" 2>/dev/null; then '
        'echo "[OK] Python dateutil module verified ready!"; '
        'else echo "[WARN] Could not verify python dateutil — check internet/image feed."; fi; '
        'if [ -f /etc/enigma2/lcd4config ]; then cp -f /etc/enigma2/lcd4config /etc/enigma2/lcd4config.bak; fi; '
        "printf '%%s' '%s' > /etc/enigma2/lcd4config; "
        'echo "[3/3] [OK] Wrote /etc/enigma2/lcd4config (%s / %s)!"'
    ) % (title, lcd_type, xml_res, install_cmd, py_bin, deps_list, dep_cmd, py_bin, py_bin, escaped_body, lcd_type, xml_res)


# ==================== v6.0.0 SAFE PHONE-TO-BOX IPTV & OSCAM INJECTORS ====================
def convert_cccam_to_oscam_reader(raw_text, label_prefix="mizou_phone"):
    lines = [l.strip() for l in to_e2_str(raw_text).splitlines() if l.strip()]
    if any(l.lower() == "[reader]" for l in lines):
        safe = [l for l in lines if not any(ch in l for ch in ("`", "$", ";", "|", "<", ">"))]
        return ("\n".join(safe) + "\n", len([l for l in safe if l.lower() == "[reader]"]))
    blocks = []
    idx = 1
    for line in lines:
        mc = re.match(r"^C:\s*([A-Za-z0-9._-]+)\s+(\d{2,5})\s+(\S+)\s+(\S+)", line, re.IGNORECASE)
        if mc:
            host, port, user, pwd = mc.groups()
            lbl = re.sub(r"[^A-Za-z0-9_-]", "_", "%s_%d" % (label_prefix, idx))
            blocks.append(
                "[reader]\nlabel = %s\nprotocol = cccam\ndevice = %s,%s\nuser = %s\npassword = %s\ninactivitytimeout = 30\ngroup = 1\ncccversion = 2.3.2\nccckeepalive = 1\ndisablecrccws = 1"
                % (lbl, host, port, user, pwd)
            )
            idx += 1
            continue
        mn = re.match(r"^N:\s*([A-Za-z0-9._-]+)\s+(\d{2,5})\s+(\S+)\s+(\S+)\s+([0-9a-fA-F\s]{28,48})", line, re.IGNORECASE)
        if mn:
            host, port, user, pwd, rkey = mn.groups()
            dkey = re.sub(r"\s+", "", rkey)[:28]
            lbl = re.sub(r"[^A-Za-z0-9_-]", "_", "%s_n_%d" % (label_prefix, idx))
            blocks.append(
                "[reader]\nlabel = %s\nprotocol = newcamd\ndevice = %s,%s\nkey = %s\nuser = %s\npassword = %s\ngroup = 1\ndisablecrccws = 1"
                % (lbl, host, port, dkey, user, pwd)
            )
            idx += 1
    return ("\n\n".join(blocks) + ("\n" if blocks else ""), len(blocks))


def _backup_file_safe(path):
    try:
        if os.path.exists(path):
            with open(path, "rb") as rf, open(path + ".bak", "wb") as wf:
                wf.write(rf.read())
    except Exception:
        pass


def inject_iptv_from_web(target, name, url):
    clean_url = to_e2_str(url).strip().replace("\r", "").replace("\n", "")
    if not (clean_url.startswith("http://") or clean_url.startswith("https://")):
        return (False, "Invalid IPTV URL — must start with http:// or https://")
    clean_name = re.sub(r"[^A-Za-z0-9 _.-]", "", to_e2_str(name or "Mizou_IPTV")).strip() or "Mizou_IPTV"
    try:
        if target == "xstreamity":
            p = "/etc/enigma2/xstreamity/playlists.txt"
            d = os.path.dirname(p)
            if not os.path.isdir(d):
                os.makedirs(d)
            _backup_file_safe(p)
            with open(p, "a") as f:
                f.write("\n# %s (mizou1984 Phone Injector)\n%s\n" % (clean_name, clean_url))
            return (True, "Saved to XStreamity (%s) with .bak backup." % p)
        if target == "jedi":
            p = "/etc/enigma2/jediplaylists/playlists.txt"
            d = os.path.dirname(p)
            if not os.path.isdir(d):
                os.makedirs(d)
            _backup_file_safe(p)
            with open(p, "a") as f:
                f.write("\n# %s (mizou1984 Phone Injector)\n%s\n" % (clean_name, clean_url))
            return (True, "Saved to JediMakerXtream (%s) with .bak backup." % p)
        if target == "bouquet":
            raw = fetch_remote_text(clean_url, timeout=18)
            if not raw:
                return (False, "Could not download M3U playlist from that URL.")
            out = ["#NAME %s" % clean_name]
            title = "IPTV"
            ch_count = 0
            for ln in raw.splitlines():
                s = ln.strip()
                if s.startswith("#EXTINF"):
                    title = (s.split(",")[-1] or "Channel").strip()
                elif s.startswith("http://") or s.startswith("https://"):
                    out.append("#SERVICE 4097:0:1:0:0:0:0:0:0:0:%s:%s" % (s.replace(":", "%3a"), title))
                    out.append("#DESCRIPTION %s" % title)
                    ch_count += 1
            if ch_count == 0:
                return (False, "No stream links found inside the M3U playlist.")
            bq_file = "/etc/enigma2/userbouquet.mizou_iptv.tv"
            _backup_file_safe(bq_file)
            with open(bq_file, "w") as f:
                f.write("\n".join(out) + "\n")
            bq_idx = "/etc/enigma2/bouquets.tv"
            cur = open(bq_idx, "r").read() if os.path.exists(bq_idx) else ""
            if "userbouquet.mizou_iptv.tv" not in cur:
                with open(bq_idx, "a") as f:
                    f.write('#SERVICE 1:7:1:0:0:0:0:0:0:0:FROM BOUQUET "userbouquet.mizou_iptv.tv" ORDER BY bouquet\n')
            try:
                fetch_remote_text("http://127.0.0.1/web/servicelistreload?mode=2", timeout=3)
            except Exception:
                pass
            return (True, "Imported %d IPTV channels into Enigma2 Bouquet & reloaded!" % ch_count)
        return (False, "Unsupported target.")
    except Exception as e:
        return (False, "Write error: %s" % str(e))


def inject_oscam_from_web(target, raw_lines):
    try:
        if target == "cccam":
            valid = [l.strip() for l in to_e2_str(raw_lines).splitlines() if re.match(r"^(C|N|L):", l.strip(), re.IGNORECASE)]
            if not valid:
                return (False, "No valid C:/N:/L: lines detected.")
            p = "/etc/CCcam.cfg"
            _backup_file_safe(p)
            with open(p, "a") as f:
                f.write("\n# Added via mizou1984 Phone Injector\n" + "\n".join(valid) + "\n")
            return (True, "Appended %d line(s) to /etc/CCcam.cfg (.bak saved)." % len(valid))
        readers_txt, count = convert_cccam_to_oscam_reader(raw_lines, "mizou_phone")
        if count <= 0:
            return (False, "No valid C:, N:, or [reader] entries detected.")
        cfg_path = "/etc/tuxbox/config/oscam-emu/oscam.server"
        for cand in (
            "/etc/tuxbox/config/oscam-emu/oscam.server",
            "/etc/tuxbox/config/oscam/oscam.server",
            "/etc/tuxbox/config/oscam.server",
        ):
            if os.path.exists(cand):
                cfg_path = cand
                break
        d = os.path.dirname(cfg_path)
        if not os.path.isdir(d):
            os.makedirs(d)
        _backup_file_safe(cfg_path)
        with open(cfg_path, "a") as f:
            f.write("\n# Added via mizou1984 Phone Injector\n" + readers_txt)
        return (True, "Appended %d OSCam reader(s) to %s (.bak saved)." % (count, cfg_path))
    except Exception as e:
        return (False, "Write error: %s" % str(e))


# ==================== v6.0.0 EMBEDDED TWISTED E2STORE WEB SERVER (PORT 8899) ====================
def get_lan_ip():
    try:
        s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        s.settimeout(1.5)
        s.connect(("8.8.8.8", 80))
        ip = s.getsockname()[0]
        s.close()
        if ip and not ip.startswith("127."):
            return ip
    except Exception:
        pass
    try:
        out = subprocess.check_output("hostname -i 2>/dev/null || ip route get 1 2>/dev/null", shell=True)
        m = re.search(r"(\d+\.\d+\.\d+\.\d+)", to_e2_str(out))
        if m and not m.group(1).startswith("127."):
            return m.group(1)
    except Exception:
        pass
    return "127.0.0.1"


def _generate_session_pin():
    raw = os.urandom(4)
    val = struct.unpack("!I", raw)[0]
    return "%06d" % (100000 + (val % 900000))


def _pin_equals(a, b):
    try:
        return hmac.compare_digest(to_e2_str(a).encode("utf-8"), to_e2_str(b).encode("utf-8"))
    except Exception:
        return to_e2_str(a) == to_e2_str(b)


def _html_escape(s):
    return to_e2_str(s).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace('"', "&quot;")


def _build_mobile_web_html(pin, box_name):
    safe_box = _html_escape(box_name)
    safe_pin = _html_escape(pin)
    return (
        '<!doctype html><html lang="ar" dir="rtl"><head><meta charset="utf-8">'
        '<meta name="viewport" content="width=device-width,initial-scale=1">'
        '<title>mizou1984 E2Store Web v' + PLUGIN_VERSION + '</title>'
        '<style>'
        '*{box-sizing:border-box}body{margin:0;font-family:system-ui,-apple-system,sans-serif;background:#090f1d;color:#f1f5f9;padding-bottom:44px}'
        'header{background:#0f172a;border-bottom:1px solid #1e293b;padding:12px 14px;position:sticky;top:0;z-index:10}'
        '.brand{font-weight:800;font-size:16px;color:#38bdf8}.sub{font-size:12px;color:#94a3b8;margin-top:3px}'
        '.tabs{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:6px;padding:10px 12px;background:#0d1424;border-bottom:1px solid #1e293b}'
        '@media(min-width:600px){.tabs{grid-template-columns:repeat(4,minmax(0,1fr))}}'
        '.tab{border:1px solid #334155;background:#111827;color:#cbd5e1;padding:9px 8px;border-radius:8px;font-size:12px;font-weight:700;text-align:center;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;cursor:pointer}'
        '.tab.active{background:#0284c7;border-color:#38bdf8;color:#fff}'
        '.wrap{max-width:760px;margin:0 auto;padding:12px}'
        '.card{background:#111827;border:1px solid #1e293b;border-radius:10px;padding:13px;margin-bottom:10px}'
        '.card.checked{border-color:#38bdf8}'
        'input,select,textarea{width:100%;background:#090f1d;border:1px solid #334155;color:#f8fafc;border-radius:8px;padding:10px;font-size:13px;margin-top:6px}'
        'input[type=checkbox]{width:18px;height:18px;margin:0;accent-color:#0284c7;flex-shrink:0}'
        'button.btn{background:#0284c7;color:#fff;border:0;border-radius:8px;padding:8px 12px;font-weight:700;font-size:12px;cursor:pointer;margin-top:6px}'
        'button.btn-ok{background:#059669}button.btn-warn{background:#dc2626}button.btn-sec{background:#1e293b;color:#e2e8f0}'
        '.row{display:flex;justify-content:space-between;align-items:center;gap:8px;flex-wrap:wrap}'
        '.title-wrap{display:flex;align-items:center;gap:8px;min-width:0;flex:1}'
        '.badge{font-family:monospace;font-size:11px;font-weight:700;color:#34d399}.badge.bad{color:#f87171}.badge.warn{color:#fbbf24}'
        '.msg{padding:10px;border-radius:8px;background:#0f291e;border:1px solid #059669;color:#a7f3d0;font-size:12px;margin-top:8px;display:none}'
        '.msg.err{background:#2d0f14;border-color:#dc2626;color:#fecaca}'
        '.batchbar{display:none;background:#0f172a;border:1px solid #0284c7;border-radius:10px;padding:10px 12px;margin-bottom:10px}'
        '.btn-group{display:flex;gap:6px;flex-wrap:wrap}'
        '</style></head><body>'
        '<header><div class="brand">mizou1984 E2Store Web v' + PLUGIN_VERSION + '</div>'
        '<div class="sub">' + safe_box + ' · ' + BOX_IMAGE_ID.upper() + ' · ' + BOX_PY_SHORT + '/' + BOX_ARCH_SHORT + '</div></header>'
        '<div class="tabs">'
        '<button type="button" class="tab active" data-tab="0">المتجر والتثبيت</button>'
        '<button type="button" class="tab" data-tab="1">حاقن IPTV و OSCam</button>'
        '<button type="button" class="tab" data-tab="2">طبيب الأعطال</button>'
        '<button type="button" class="tab" data-tab="3">شاشة Lcd4linux</button>'
        '</div><div class="wrap">'
        '<div id="t0">'
        '<div class="card">'
        '<input id="q" type="search" placeholder="ابحث عن بلوجن أو سكين أو باك آب (JAKITAKI / Ciefp)...">'
        '<select id="cat"><option value="all">كل الأقسام</option></select>'
        '<div id="st_msg" class="msg"></div>'
        '</div>'
        '<div id="batch_bar" class="batchbar"><div class="row">'
        '<b id="batch_lbl">تم تحديد 0</b>'
        '<div class="btn-group">'
        '<button type="button" class="btn btn-ok" id="btn_batch_go">تثبيت المحدد دفعة واحدة</button>'
        '<button type="button" class="btn btn-sec" id="btn_batch_clr">مسح</button>'
        '</div></div></div>'
        '<div id="plist"><div class="card">جارٍ تحميل القائمة من الرسيفر...</div></div>'
        '</div>'
        '<div id="t1" style="display:none"><div class="card"><b>إرسال اشتراك IPTV من الهاتف مباشرة للرسيفر</b>'
        '<select id="iptv_tgt"><option value="xstreamity">XStreamity (playlists.txt)</option><option value="jedi">JediMakerXtream</option><option value="bouquet">باقة قنوات مباشرة (UserBouquet .tv)</option></select>'
        '<input id="iptv_name" value="Phone_IPTV" placeholder="اسم القائمة">'
        '<textarea id="iptv_url" rows="3" dir="ltr" placeholder="الصق رابط M3U / Xtream get.php الكامل هنا..."></textarea>'
        '<button type="button" class="btn btn-ok" id="btn_send_iptv">إرسال إلى الرسيفر الآن</button><div id="iptv_msg" class="msg"></div></div>'
        '<div class="card"><b>لصق أسطر CCcam / OSCam من الهاتف مباشرة</b>'
        '<select id="osc_tgt"><option value="oscam">OSCam (تحويل تلقائي إلى oscam.server)</option><option value="cccam">CCcam (/etc/CCcam.cfg)</option></select>'
        '<textarea id="osc_lines" rows="4" dir="ltr" placeholder="C: host port user pass&#10;أو [reader] جاهز..."></textarea>'
        '<button type="button" class="btn" id="btn_send_oscam">حفظ السيرفر في الرسيفر</button><div id="osc_msg" class="msg"></div></div></div>'
        '<div id="t2" style="display:none"><div class="card"><div class="row"><b>تقارير الشاشة الخضراء والزرقاء (AI Crash Doctor)</b>'
        '<button type="button" class="btn btn-sec" id="btn_reload_crash">تحديث الفحص</button></div><div id="cr_msg" class="msg"></div></div><div id="clist"></div></div>'
        '<div id="t3" style="display:none"><div class="card"><b>قوالب شاشة الرسيفر الأمامية الملونة (Lcd4linux)</b>'
        '<p class="sub">اختر نمط العرض ليتم تطبيقه مباشرة على /etc/enigma2/lcd4config مع نسخة احتياطية .bak</p>'
        '<div id="lcd_msg" class="msg"></div>'
        '<div class="btn-group" style="flex-direction:column;margin-top:8px">'
        '<button type="button" class="btn lcd-btn" data-preset="full_color_picon">1. شعار القناة + الساعة + شريط التقدم + الإشارة</button>'
        '<button type="button" class="btn btn-sec lcd-btn" data-preset="cinema_clock">2. النمط السينمائي الهادئ (Picon + ساعة ذهبية)</button>'
        '<button type="button" class="btn btn-sec lcd-btn" data-preset="pro_telemetry">3. نمط المعلومات الاحترافي (SNR + 4K)</button>'
        '<button type="button" class="btn btn-sec lcd-btn" data-preset="standby_clock">4. الساعة الليلية لوضع الاستعداد + الطقس</button>'
        '</div></div></div></div>'
        '<script>'
        'var PIN=' + json.dumps(safe_pin) + ';'
        'var PLUGINS=[];'
        'var BATCH={};'
        'var ACTIVE_FAM=null;'
        'function el(tag,cls,txt){var n=document.createElement(tag);if(cls)n.className=cls;if(txt!==undefined&&txt!==null)n.textContent=txt;return n;}'
        'function showTab(i){for(var k=0;k<4;k++){document.getElementById("t"+k).style.display=(k===i?"block":"none");}var ts=document.querySelectorAll(".tab");for(var j=0;j<ts.length;j++){ts[j].classList.toggle("active",j===i);}if(i===2)loadCrashes();}'
        'function flash(id,txt,err){var e=document.getElementById(id);e.textContent=txt;e.className="msg"+(err?" err":"");e.style.display="block";}'
        'function api(path,body){var opts={method:body?"POST":"GET",headers:{"X-Mizou-Pin":PIN,"Content-Type":"application/json"}};if(body)opts.body=JSON.stringify(body);return fetch(path+(path.indexOf("?")>-1?"&":"?")+"pin="+encodeURIComponent(PIN),opts).then(function(r){if(!r.ok){throw new Error("HTTP "+r.status);}return r.json();});}'
        'function updateBatchBar(){var cnt=0;for(var k in BATCH){if(BATCH[k])cnt++;}var bar=document.getElementById("batch_bar");bar.style.display=cnt>0?"block":"none";document.getElementById("batch_lbl").textContent="تم تحديد "+cnt+" إضافة للتثبيت الجماعي";}'
        'function populateCats(){var sel=document.getElementById("cat");var seen={};while(sel.options.length>1)sel.remove(1);for(var i=0;i<PLUGINS.length;i++){var c=PLUGINS[i].category||"other";if(!seen[c]){seen[c]=1;var o=document.createElement("option");o.value=c;o.textContent=c;sel.appendChild(o);}}}'
        'function loadPlugins(){api("/api/plugins").then(function(d){PLUGINS=d.plugins||[];populateCats();renderPlugins();}).catch(function(err){var box=document.getElementById("plist");box.innerHTML="";var c=el("div","card");c.appendChild(el("b","","تعذر تحميل القائمة: "+err.message));var rb=el("button","btn","إعادة المحاولة");rb.type="button";rb.onclick=loadPlugins;c.appendChild(document.createElement("br"));c.appendChild(rb);box.appendChild(c);});}'
        'function renderPlugins(){var q=(document.getElementById("q").value||"").toLowerCase();var cat=document.getElementById("cat").value;if(q)ACTIVE_FAM=null;var base=PLUGINS.filter(function(p){if(cat!=="all"&&p.category!==cat)return false;if(!q)return true;return (p.name+" "+p.id+" "+p.category+" "+(p.developer||"")+" "+(p.family_title||"")).toLowerCase().indexOf(q)>-1;});var box=document.getElementById("plist");box.innerHTML="";if(!base.length){box.appendChild(el("div","card","لا توجد نتائج مطابقة."));return;}if(ACTIVE_FAM){var fItems=base.filter(function(p){return p.family===ACTIVE_FAM;});if(!fItems.length){ACTIVE_FAM=null;}else{var hdr=el("div","card");var hr=el("div","row");hr.appendChild(el("b","", (fItems[0].family_title||ACTIVE_FAM)+" ("+fItems.length+" نسخ)"));var bb=el("button","btn btn-sec","العودة للقائمة");bb.type="button";bb.onclick=function(){ACTIVE_FAM=null;renderPlugins();};hr.appendChild(bb);hdr.appendChild(hr);box.appendChild(hdr);renderLeafCards(fItems,box);return;}}var entries=[];if(!q){var buckets={};for(var i=0;i<base.length;i++){var fk=base[i].family||"";if(fk){if(!buckets[fk])buckets[fk]=[];buckets[fk].push(base[i]);}}var seenF={};for(var j=0;j<base.length;j++){var fp=base[j];var fk2=fp.family||"";if(fk2&&buckets[fk2]&&buckets[fk2].length>=2){if(seenF[fk2])continue;seenF[fk2]=1;entries.push({isFam:true,key:fk2,title:fp.family_title||fk2,items:buckets[fk2]});}else{entries.push({isFam:false,p:fp});}}}else{for(var k=0;k<base.length;k++)entries.push({isFam:false,p:base[k]});}entries=entries.slice(0,80);var leaves=[];for(var m=0;m<entries.length;m++){var ent=entries[m];if(ent.isFam){(function(f){var card=el("div","card");var top=el("div","row");top.appendChild(el("b","",f.title));top.appendChild(el("span","badge",f.items.length+" نسخ"));card.appendChild(top);card.appendChild(el("div","sub",(f.items[0].category||"")+" · مجلد نسخ متعددة"));var bo=el("button","btn","عرض جميع النسخ ("+f.items.length+")");bo.type="button";bo.onclick=function(){ACTIVE_FAM=f.key;renderPlugins();};card.appendChild(bo);box.appendChild(card);})(ent);}else{leaves.push(ent.p);}}if(leaves.length)renderLeafCards(leaves,box);}'
        'function renderLeafCards(list,box){for(var i=0;i<list.length;i++){(function(p){var checked=!!BATCH[p.id];var card=el("div","card"+(checked?" checked":""));var top=el("div","row");var tw=el("label","title-wrap");var cb=document.createElement("input");cb.type="checkbox";cb.checked=checked;cb.onchange=function(){if(cb.checked){BATCH[p.id]=true;card.classList.add("checked");}else{delete BATCH[p.id];card.classList.remove("checked");}updateBatchBar();};tw.appendChild(cb);tw.appendChild(el("b","",p.name));var bc=p.compat_state==="bad"?"bad":(p.compat_state==="warn"?"warn":"");top.appendChild(tw);top.appendChild(el("span","badge "+bc,p.compat_badge));card.appendChild(top);card.appendChild(el("div","sub","v"+p.version+" · "+(p.developer||"")+" · "+(p.category||"")+" · يعمل: "+p.works+" | لا يعمل: "+p.broken));var act=el("div","row");var bInst=el("button","btn","تثبيت على الرسيفر");bInst.type="button";bInst.onclick=function(){installP(p.id);};var vg=el("div","btn-group");var bOk=el("button","btn btn-ok","تعمل");bOk.type="button";bOk.onclick=function(){voteP(p.id,true);};var bBad=el("button","btn btn-warn","لا تعمل");bBad.type="button";bBad.onclick=function(){voteP(p.id,false);};vg.appendChild(bOk);vg.appendChild(bBad);act.appendChild(bInst);act.appendChild(vg);card.appendChild(act);box.appendChild(card);})(list[i]);}}'
        'function installP(id){flash("st_msg","جارٍ إرسال أمر التثبيت للرسيفر...");api("/api/install",{plugin_id:id}).then(function(d){flash("st_msg",d.message||"تم بدء التثبيت",!d.ok);}).catch(function(e){flash("st_msg","خطأ: "+e.message,true);});}'
        'function installBatch(){var ids=[];for(var k in BATCH){if(BATCH[k])ids.push(k);}if(!ids.length)return;flash("st_msg","جارٍ بدء التثبيت الجماعي ("+ids.length+" إضافات)...");api("/api/install_batch",{plugin_ids:ids}).then(function(d){flash("st_msg",d.message||"تم بدء التثبيت الجماعي",!d.ok);if(d.ok){BATCH={};updateBatchBar();renderPlugins();}}).catch(function(e){flash("st_msg","خطأ: "+e.message,true);});}'
        'function voteP(id,w){api("/api/compat/vote",{plugin_id:id,works:w}).then(function(d){flash("st_msg",d.message||"تم حفظ تقييمك",!d.ok);loadPlugins();}).catch(function(e){flash("st_msg","خطأ: "+e.message,true);});}'
        'function sendIptv(){api("/api/inject/iptv",{target:document.getElementById("iptv_tgt").value,name:document.getElementById("iptv_name").value,url:document.getElementById("iptv_url").value}).then(function(d){flash("iptv_msg",d.message,!d.ok);}).catch(function(e){flash("iptv_msg","خطأ: "+e.message,true);});}'
        'function sendOscam(){api("/api/inject/oscam",{target:document.getElementById("osc_tgt").value,lines:document.getElementById("osc_lines").value}).then(function(d){flash("osc_msg",d.message,!d.ok);}).catch(function(e){flash("osc_msg","خطأ: "+e.message,true);});}'
        'function loadCrashes(){var box=document.getElementById("clist");box.innerHTML="";box.appendChild(el("div","card","جارٍ فحص ملفات الأعطال..."));api("/api/crashes").then(function(d){var arr=d.crashes||[];box.innerHTML="";if(!arr.length){box.appendChild(el("div","card","لا توجد ملفات أعطال (Crash Logs) — جهازك يعمل بسلاسة!"));return;}for(var i=0;i<arr.length;i++){(function(c){var card=el("div","card");var top=el("div","row");top.appendChild(el("b","",c.culprit));top.appendChild(el("span","badge warn",c.severity));card.appendChild(top);card.appendChild(el("div","sub",c.filename+" · "+c.tech_error));var p=el("p","",c.summary);p.style.fontSize="13px";card.appendChild(p);var bf=el("button","btn btn-ok","إصلاح مباشر: "+c.fix_label);bf.type="button";bf.onclick=function(){fixCrash(c.fix_action,c.fix_target||"");};card.appendChild(bf);box.appendChild(card);})(arr[i]);}}).catch(function(e){box.innerHTML="";box.appendChild(el("div","card","تعذر قراءة الأعطال: "+e.message));});}'
        'function fixCrash(act,tgt){flash("cr_msg","جارٍ تنفيذ الإصلاح الآمن...");api("/api/crashes/fix",{action:act,target:tgt}).then(function(d){flash("cr_msg",d.message,!d.ok);}).catch(function(e){flash("cr_msg","خطأ: "+e.message,true);});}'
        'function setLcd(pid){api("/api/lcd4linux/preset",{preset_id:pid}).then(function(d){flash("lcd_msg",d.message,!d.ok);}).catch(function(e){flash("lcd_msg","خطأ: "+e.message,true);});}'
        'var tabs=document.querySelectorAll(".tab");for(var ti=0;ti<tabs.length;ti++){(function(idx){tabs[idx].onclick=function(){showTab(idx);};})(ti);}'
        'document.getElementById("q").addEventListener("input",renderPlugins);'
        'document.getElementById("cat").addEventListener("change",function(){ACTIVE_FAM=null;renderPlugins();});'
        'document.getElementById("btn_batch_go").addEventListener("click",installBatch);'
        'document.getElementById("btn_batch_clr").addEventListener("click",function(){BATCH={};updateBatchBar();renderPlugins();});'
        'document.getElementById("btn_send_iptv").addEventListener("click",sendIptv);'
        'document.getElementById("btn_send_oscam").addEventListener("click",sendOscam);'
        'document.getElementById("btn_reload_crash").addEventListener("click",loadCrashes);'
        'var lbtns=document.querySelectorAll(".lcd-btn");for(var li=0;li<lbtns.length;li++){(function(btn){btn.onclick=function(){setLcd(btn.getAttribute("data-preset"));};})(lbtns[li]);}'
        'loadPlugins();'
        '</script></body></html>'
    )


class MizouWebRemoteManager(object):
    def __init__(self):
        self.port = WEB_REMOTE_PORT
        self.pin = _generate_session_pin()
        self.listener = None
        self.running = False
        self.catalog_ref = PLUGIN_CATALOG
        self.box_name = "Enigma2 Receiver"

    def get_url(self):
        return "http://%s:%d/?pin=%s" % (get_lan_ip(), self.port, self.pin)

    def rotate_pin(self):
        self.pin = _generate_session_pin()
        generate_qr_png(self.get_url(), WEB_QR_PNG_PATH)
        return self.pin

    def check_pin(self, request):
        hdr = request.getHeader(b"x-mizou-pin") or request.getHeader("x-mizou-pin")
        if hdr:
            if isinstance(hdr, bytes):
                hdr = hdr.decode("utf-8", "ignore")
            if _pin_equals(hdr, self.pin):
                return True
        qpins = request.args.get(b"pin") or request.args.get("pin") or []
        if qpins:
            qp = qpins[0]
            if isinstance(qp, bytes):
                qp = qp.decode("utf-8", "ignore")
            if _pin_equals(qp, self.pin):
                return True
        return False

    def start(self, catalog_ref=None, box_name=None):
        if catalog_ref is not None:
            self.catalog_ref = catalog_ref
        if box_name:
            self.box_name = box_name
        generate_qr_png(self.get_url(), WEB_QR_PNG_PATH)
        if self.running and self.listener is not None:
            return (True, self.get_url())
        try:
            from twisted.web import server as tw_server, resource as tw_resource
            from twisted.internet import reactor as tw_reactor
            mgr = self

            class MizouWebResource(tw_resource.Resource):
                isLeaf = True

                def _json(self, req, payload, code=200):
                    req.setResponseCode(code)
                    req.setHeader(b"Content-Type", b"application/json; charset=utf-8")
                    req.setHeader(b"Cache-Control", b"no-store")
                    return json.dumps(payload).encode("utf-8")

                def _read_json(self, req):
                    try:
                        raw = req.content.read()
                        if isinstance(raw, bytes):
                            raw = raw.decode("utf-8", "ignore")
                        return json.loads(raw) if raw else {}
                    except Exception:
                        return {}

                def render_GET(self, req):
                    try:
                        path = req.path.decode("utf-8", "ignore") if isinstance(req.path, bytes) else req.path
                        if path == "/favicon.ico":
                            req.setResponseCode(204)
                            return b""
                        if not mgr.check_pin(req):
                            req.setResponseCode(403)
                            req.setHeader(b"Content-Type", b"text/plain; charset=utf-8")
                            return b"Access denied: scan the QR Code on your TV screen (invalid or missing PIN)."
                        if path == "/" or path == "":
                            req.setHeader(b"Content-Type", b"text/html; charset=utf-8")
                            req.setHeader(b"Cache-Control", b"no-store")
                            return _build_mobile_web_html(mgr.pin, mgr.box_name).encode("utf-8")
                        if path == "/api/status":
                            return self._json(req, {
                                "ok": True,
                                "version": PLUGIN_VERSION,
                                "image": BOX_IMAGE_ID,
                                "arch": BOX_ARCH_ID,
                                "python": BOX_PY_SHORT,
                                "flash_mb": get_free_flash_mb("/", force=False),
                                "ram_mb": get_free_ram_mb(force=False),
                            })
                        if path == "/api/plugins":
                            items = []
                            for p in mgr.catalog_ref:
                                badge, state, w, b = get_plugin_compat_info(p)
                                items.append({
                                    "id": p.get("id", ""),
                                    "name": p.get("name", ""),
                                    "developer": p.get("developer", ""),
                                    "category": p.get("category", ""),
                                    "family": p.get("family", ""),
                                    "family_title": p.get("family_title", ""),
                                    "version": p.get("version", ""),
                                    "compat_badge": badge,
                                    "compat_state": state,
                                    "works": w,
                                    "broken": b,
                                })
                            return self._json(req, {"ok": True, "plugins": items})
                        if path == "/api/crashes":
                            logs = discover_crash_logs()
                            diags = [analyze_crash_log_file(fp, fn, mt, kb, "ar") for mt, fp, fn, kb in logs[:10]]
                            return self._json(req, {"ok": True, "crashes": diags})
                        return self._json(req, {"ok": False, "message": "Not found"}, 404)
                    except Exception as e:
                        return self._json(req, {"ok": False, "message": str(e)}, 500)

                def render_POST(self, req):
                    try:
                        path = req.path.decode("utf-8", "ignore") if isinstance(req.path, bytes) else req.path
                        if not mgr.check_pin(req):
                            return self._json(req, {"ok": False, "message": "Invalid session PIN."}, 403)
                        body = self._read_json(req)
                        if path == "/api/install":
                            pid = to_e2_str(body.get("plugin_id", "")).strip()
                            found = [p for p in mgr.catalog_ref if p.get("id") == pid]
                            if not found:
                                return self._json(req, {"ok": False, "message": "Plugin not found in verified catalog."}, 404)
                            p = found[0]
                            register_installed_plugin(pid)
                            cmd = wrap_exec_command(p["cmd_dpkg"] if IS_DREAMOS else p["cmd_opkg"])
                            def _run_bg(c):
                                try:
                                    subprocess.Popen(c, shell=True, stdout=open("/tmp/mizou1984_web_install.log", "w"), stderr=subprocess.STDOUT)
                                except Exception:
                                    pass
                            th = threading.Thread(target=_run_bg, args=(cmd,))
                            th.daemon = True
                            th.start()
                            return self._json(req, {"ok": True, "message": "Started install for %s on receiver!" % to_e2_str(p.get("name", pid))})
                        if path == "/api/install_batch":
                            pids = body.get("plugin_ids") or []
                            if not isinstance(pids, list) or not pids:
                                return self._json(req, {"ok": False, "message": "No plugins selected."}, 400)
                            by_id = dict([(p.get("id"), p) for p in mgr.catalog_ref])
                            selected = [by_id[pid] for pid in pids if pid in by_id]
                            if not selected:
                                return self._json(req, {"ok": False, "message": "Selected plugins not found."}, 404)
                            cmd = wrap_exec_command(build_batch_install_cmd(selected))
                            def _run_batch(c):
                                try:
                                    subprocess.Popen(c, shell=True, stdout=open("/tmp/mizou1984_web_install.log", "w"), stderr=subprocess.STDOUT)
                                except Exception:
                                    pass
                            th = threading.Thread(target=_run_batch, args=(cmd,))
                            th.daemon = True
                            th.start()
                            return self._json(req, {"ok": True, "message": "Started batch install (%d plugins) on receiver!" % len(selected)})
                        if path == "/api/compat/vote":
                            pid = to_e2_str(body.get("plugin_id", "")).strip()
                            works = bool(body.get("works", True))
                            if not any(p.get("id") == pid for p in mgr.catalog_ref):
                                return self._json(req, {"ok": False, "message": "Unknown plugin ID."}, 400)
                            save_local_compat_vote(pid, works)
                            return self._json(req, {"ok": True, "message": "Saved compatibility rating (%s) for %s!" % ("Works" if works else "Broken", BOX_IMAGE_ID)})
                        if path == "/api/inject/iptv":
                            ok, msg = inject_iptv_from_web(body.get("target", "xstreamity"), body.get("name", "Phone_IPTV"), body.get("url", ""))
                            return self._json(req, {"ok": ok, "message": msg}, 200 if ok else 400)
                        if path == "/api/inject/oscam":
                            ok, msg = inject_oscam_from_web(body.get("target", "oscam"), body.get("lines", ""))
                            return self._json(req, {"ok": ok, "message": msg}, 200 if ok else 400)
                        if path == "/api/crashes/fix":
                            act = to_e2_str(body.get("action", ""))
                            tgt = to_e2_str(body.get("target", ""))
                            if act not in ("reset_skin", "disable_plugin", "clean_pyc", "install_module", "repair_pkg"):
                                return self._json(req, {"ok": False, "message": "Unsupported fix action."}, 400)
                            cmd = build_crash_fix_cmd(act, tgt)
                            try:
                                subprocess.Popen(cmd, shell=True, stdout=open("/tmp/mizou1984_web_fix.log", "w"), stderr=subprocess.STDOUT)
                                return self._json(req, {"ok": True, "message": "Executed repair action (%s) on receiver!" % act})
                            except Exception as e:
                                return self._json(req, {"ok": False, "message": str(e)}, 500)
                        if path == "/api/lcd4linux/preset":
                            preset_id = to_e2_str(body.get("preset_id", ""))
                            ok, msg = apply_lcd4linux_preset_local(preset_id)
                            if ok and (not os.path.isdir("/usr/lib/enigma2/python/Plugins/Extensions/LCD4linux") or not _check_mod_available("dateutil")):
                                lcmd = wrap_exec_command(build_lcd4linux_preset_cmd(preset_id), "Lcd4linux Dependencies")
                                def _run_lcd_deps(c):
                                    try:
                                        subprocess.Popen(c, shell=True, stdout=open("/tmp/mizou1984_web_lcd.log", "w"), stderr=subprocess.STDOUT)
                                    except Exception:
                                        pass
                                th = threading.Thread(target=_run_lcd_deps, args=(lcmd,))
                                th.daemon = True
                                th.start()
                                msg = msg + " Installing missing Lcd4linux / python3-dateutil dependencies in background."
                            return self._json(req, {"ok": ok, "message": msg}, 200 if ok else 400)
                        return self._json(req, {"ok": False, "message": "Unknown endpoint."}, 404)
                    except Exception as e:
                        return self._json(req, {"ok": False, "message": str(e)}, 500)

            site = tw_server.Site(MizouWebResource())
            self.listener = tw_reactor.listenTCP(self.port, site)
            self.running = True
            return (True, self.get_url())
        except Exception as e:
            self.running = False
            return (False, str(e))

    def stop(self):
        if self.listener is not None:
            try:
                self.listener.stopListening()
            except Exception:
                pass
            self.listener = None
        self.running = False


WEB_REMOTE_MGR = MizouWebRemoteManager()


class Mizou1984WebRemoteScreen(Screen):
    def __init__(self, session, catalog_ref, box_name, theme_id):
        t = PANEL_THEMES.get(theme_id, PANEL_THEMES["midnight_cyan"])
        if DESKTOP_WIDTH >= 1900:
            self.skin = (
                '<screen name="Mizou1984WebRemoteScreen" position="0,0" size="1920,1080" flags="wfNoBorder" backgroundColor="' + t["bg"] + '">'
                '<eLabel position="0,0" size="1920,110" backgroundColor="' + t["bar"] + '" zPosition="-1" />'
                '<eLabel position="0,110" size="1920,4" backgroundColor="' + t["accent"] + '" zPosition="-1" />'
                '<widget name="title" position="60,26" size="1400,56" font="Regular;40" foregroundColor="' + t["text"] + '" backgroundColor="' + t["bar"] + '" transparent="1" />'
                '<eLabel position="140,190" size="340,340" backgroundColor="#ffffff" zPosition="0" />'
                '<widget name="qr_pic" position="180,230" size="260,260" alphatest="blend" zPosition="2" />'
                '<widget name="status" position="540,195" size="1260,70" font="Regular;34" foregroundColor="' + t["accent_light"] + '" backgroundColor="' + t["bg"] + '" transparent="1" />'
                '<widget name="url" position="540,280" size="1260,70" font="Regular;36" foregroundColor="' + t["text"] + '" backgroundColor="' + t["bg"] + '" transparent="1" />'
                '<widget name="pin" position="540,360" size="1260,60" font="Regular;32" foregroundColor="#34d399" backgroundColor="' + t["bg"] + '" transparent="1" />'
                '<widget name="guide" position="540,450" size="1260,420" font="Regular;27" foregroundColor="' + t["muted"] + '" backgroundColor="' + t["bg"] + '" transparent="1" />'
                '<eLabel position="0,976" size="1920,104" backgroundColor="' + t["bar"] + '" zPosition="-1" />'
                '<widget name="k_red" position="70,1004" size="380,46" font="Regular;26" foregroundColor="#f87171" backgroundColor="' + t["bar"] + '" transparent="1" />'
                '<widget name="k_green" position="510,1004" size="420,46" font="Regular;26" foregroundColor="#34d399" backgroundColor="' + t["bar"] + '" transparent="1" />'
                '<widget name="k_yellow" position="980,1004" size="420,46" font="Regular;26" foregroundColor="#fbbf24" backgroundColor="' + t["bar"] + '" transparent="1" />'
                '<widget name="k_blue" position="1440,1004" size="420,46" font="Regular;26" foregroundColor="' + t["accent_light"] + '" backgroundColor="' + t["bar"] + '" transparent="1" />'
                '</screen>'
            )
        else:
            self.skin = (
                '<screen name="Mizou1984WebRemoteScreen" position="0,0" size="1280,720" flags="wfNoBorder" backgroundColor="' + t["bg"] + '">'
                '<eLabel position="0,0" size="1280,76" backgroundColor="' + t["bar"] + '" zPosition="-1" />'
                '<eLabel position="0,76" size="1280,3" backgroundColor="' + t["accent"] + '" zPosition="-1" />'
                '<widget name="title" position="40,18" size="1000,40" font="Regular;28" foregroundColor="' + t["text"] + '" backgroundColor="' + t["bar"] + '" transparent="1" />'
                '<eLabel position="70,120" size="290,290" backgroundColor="#ffffff" zPosition="0" />'
                '<widget name="qr_pic" position="85,135" size="260,260" alphatest="blend" zPosition="2" />'
                '<widget name="status" position="400,125" size="840,50" font="Regular;24" foregroundColor="' + t["accent_light"] + '" backgroundColor="' + t["bg"] + '" transparent="1" />'
                '<widget name="url" position="400,185" size="840,50" font="Regular;24" foregroundColor="' + t["text"] + '" backgroundColor="' + t["bg"] + '" transparent="1" />'
                '<widget name="pin" position="400,240" size="840,42" font="Regular;22" foregroundColor="#34d399" backgroundColor="' + t["bg"] + '" transparent="1" />'
                '<widget name="guide" position="400,300" size="840,310" font="Regular;20" foregroundColor="' + t["muted"] + '" backgroundColor="' + t["bg"] + '" transparent="1" />'
                '<eLabel position="0,648" size="1280,72" backgroundColor="' + t["bar"] + '" zPosition="-1" />'
                '<widget name="k_red" position="40,668" size="280,32" font="Regular;20" foregroundColor="#f87171" backgroundColor="' + t["bar"] + '" transparent="1" />'
                '<widget name="k_green" position="340,668" size="290,32" font="Regular;20" foregroundColor="#34d399" backgroundColor="' + t["bar"] + '" transparent="1" />'
                '<widget name="k_yellow" position="650,668" size="290,32" font="Regular;20" foregroundColor="#fbbf24" backgroundColor="' + t["bar"] + '" transparent="1" />'
                '<widget name="k_blue" position="960,668" size="290,32" font="Regular;20" foregroundColor="' + t["accent_light"] + '" backgroundColor="' + t["bar"] + '" transparent="1" />'
                '</screen>'
            )
        Screen.__init__(self, session)
        self.catalog_ref = catalog_ref
        self.box_name = box_name
        self["title"] = Label("mizou1984 E2Store Web Remote  —  Scan QR from Phone (Port %d)" % WEB_REMOTE_PORT)
        self["qr_pic"] = Pixmap()
        self["status"] = Label("")
        self["url"] = Label("")
        self["pin"] = Label("")
        self["guide"] = Label(
            "1. Open your phone camera (on the same Wi-Fi network) and scan the QR Code.\n"
            "2. E2Store Web opens immediately — no IP typing needed!\n"
            "3. Browse & 1-Tap install plugins with Live Compatibility Badges.\n"
            "4. Paste IPTV (M3U/Xtream) or OSCam/CCcam lines straight from your phone.\n"
            "5. Read Crash Log Doctor reports & apply Lcd4linux presets from your phone."
        )
        self["k_red"] = Label("RED: Close (Keep Running)")
        self["k_green"] = Label("GREEN: Stop / Start Server")
        self["k_yellow"] = Label("YELLOW: New Security PIN")
        self["k_blue"] = Label("BLUE: Stop & Exit")
        self["actions"] = ActionMap(
            ["OkCancelActions", "ColorActions"],
            {
                "cancel": self.close,
                "red": self.close,
                "green": self.onToggleServer,
                "yellow": self.onRotatePin,
                "blue": self.onStopAndClose,
            },
            -2,
        )
        self.onLayoutFinish.append(self.ensureStartedAndRender)

    def ensureStartedAndRender(self):
        ok, info = WEB_REMOTE_MGR.start(self.catalog_ref, self.box_name)
        self.refreshDisplay(ok, info)

    def refreshDisplay(self, ok=True, info=""):
        if WEB_REMOTE_MGR.running:
            self["status"].setText("STATUS: RUNNING on Twisted Port %d (LAN Only)" % WEB_REMOTE_MGR.port)
            self["url"].setText(WEB_REMOTE_MGR.get_url())
            self["pin"].setText("Session Security PIN:  %s" % WEB_REMOTE_MGR.pin)
        else:
            self["status"].setText("STATUS: STOPPED (%s)" % to_e2_str(info)[:60])
            self["url"].setText("Press GREEN to start E2Store Web Server")
            self["pin"].setText("PIN: %s" % WEB_REMOTE_MGR.pin)
        try:
            if os.path.exists(WEB_QR_PNG_PATH) and self["qr_pic"].instance is not None:
                self["qr_pic"].instance.setPixmapFromFile(WEB_QR_PNG_PATH)
        except Exception:
            pass

    def onToggleServer(self):
        if WEB_REMOTE_MGR.running:
            WEB_REMOTE_MGR.stop()
            self.refreshDisplay(False, "Stopped by user")
        else:
            ok, info = WEB_REMOTE_MGR.start(self.catalog_ref, self.box_name)
            self.refreshDisplay(ok, info)

    def onRotatePin(self):
        WEB_REMOTE_MGR.rotate_pin()
        self.refreshDisplay(True, "")

    def onStopAndClose(self):
        WEB_REMOTE_MGR.stop()
        self.close()


# ==================== v6.2.0 GRID ICONS (96PX), LIVE TELEMETRY & EXECUTION CONSOLE ====================
GRID_ICON_DIR = "/tmp/mizou1984_icons"
_GRID_ICON_READY = False
_NET_STATUS_CACHE = {"state": "Checking", "ts": 0.0, "inflight": False}
_LAN_IP_CACHE = {"ip": "", "ts": 0.0}
_IMAGE_NAME_CACHE = None

_ICON_THEMES = {
    "addons_hub": ((14, 116, 144), (56, 189, 248), "tools"),
    "visuals_hub": ((109, 40, 217), (192, 132, 252), "skin"),
    "system_hub": ((4, 120, 87), (52, 211, 153), "backup"),
    "__crash_doctor__": ((185, 28, 28), (248, 113, 113), "crash"),
    "__orphan_cleaner__": ((180, 83, 9), (251, 191, 36), "clean"),
    "__system_care__": ((15, 118, 110), (45, 212, 191), "care"),
    "__web_remote__": ((29, 78, 216), (96, 165, 250), "qr"),
    "__auto_picons__": ((2, 132, 199), (56, 189, 248), "dish"),
    "all": ((51, 65, 85), (148, 163, 184), "all"),
    "panels": ((2, 132, 199), (125, 211, 252), "tools"),
    "plugins_hub": ((13, 148, 136), (94, 234, 212), "tools"),
    "softcams": ((190, 24, 93), (244, 114, 182), "key"),
    "iptv": ((37, 99, 235), (147, 197, 253), "tv"),
    "sports_media": ((22, 163, 74), (134, 239, 172), "ball"),
    "epg_subtitles": ((79, 70, 229), (165, 180, 252), "sub"),
    "skins": ((124, 58, 237), (216, 180, 254), "skin"),
    "channels": ((8, 145, 178), (103, 232, 249), "dish"),
    "picons_feeds": ((147, 51, 234), (216, 180, 254), "dish"),
    "bootlogos": ((219, 39, 119), (249, 168, 212), "boot"),
    "images": ((3, 105, 161), (56, 189, 248), "tv"),
    "multiboot": ((217, 119, 6), (253, 224, 71), "boot"),
    "backup": ((5, 150, 105), (110, 231, 183), "backup"),
    "system_tools": ((71, 85, 105), (203, 213, 225), "care"),
    "web_remote": ((29, 78, 216), (96, 165, 250), "qr"),
    "lcd4linux": ((14, 116, 144), (103, 232, 249), "tv"),
    "doctor": ((220, 38, 38), (252, 165, 165), "crash"),
    "uninstall": ((194, 65, 12), (253, 186, 116), "clean"),
    "ram_boost": ((5, 150, 105), (110, 231, 183), "care"),
    "quick_filter": ((109, 40, 217), (196, 181, 253), "all"),
}


def _render_grid_icon_png(bg_rgb, hi_rgb, glyph, out_path, sz=96):
    rows = []
    white = (248, 250, 252)
    r_outer = max(14, int(round(sz * 14.0 / 72.0)))
    bw = max(3, int(round(sz * 3.0 / 72.0)))
    for py in range(sz):
        row = bytearray([0])
        dy = 0
        if py < r_outer:
            dy = r_outer - py
        elif py >= sz - r_outer:
            dy = py - (sz - 1 - r_outer)
        shade = 1.0 - (0.22 * (float(py) / float(sz)))
        y = int(round(py * 72.0 / float(sz)))
        for px in range(sz):
            dx = 0
            if px < r_outer:
                dx = r_outer - px
            elif px >= sz - r_outer:
                dx = px - (sz - 1 - r_outer)
            dist2 = (dx * dx) + (dy * dy)
            if dist2 > (r_outer * r_outer):
                row.extend(struct.pack("!BBBB", 0, 0, 0, 0))
                continue
            in_border = (px < bw or px >= sz - bw or py < bw or py >= sz - bw or dist2 > ((r_outer - bw) * (r_outer - bw)))
            if in_border:
                pr, pg, pb = hi_rgb
            else:
                pr = int(bg_rgb[0] * shade)
                pg = int(bg_rgb[1] * shade)
                pb = int(bg_rgb[2] * shade)
            x = int(round(px * 72.0 / float(sz)))
            is_fg = False
            is_hi = False
            if glyph == "tv":
                if (14 <= x <= 57 and 18 <= y <= 46 and (x in (14, 15, 56, 57) or y in (18, 19, 45, 46))):
                    is_fg = True
                elif (24 <= x <= 47 and 51 <= y <= 54) or (33 <= x <= 38 and 46 <= y <= 51):
                    is_fg = True
                elif 30 <= x <= 44 and 25 <= y <= 39 and (y - 25) >= (x - 30) // 2 and (39 - y) >= (x - 30) // 2:
                    is_hi = True
            elif glyph == "skin":
                if (16 <= x <= 44 and 18 <= y <= 46) and (x < 20 or x > 40 or y < 22 or y > 42):
                    is_fg = True
                elif 28 <= x <= 56 and 28 <= y <= 54:
                    is_hi = True
            elif glyph == "key":
                c2 = (x - 26) * (x - 26) + (y - 28) * (y - 28)
                if 25 <= c2 <= 100 or (35 <= x <= 56 and 26 <= y <= 30) or (46 <= x <= 54 and 30 <= y <= 39):
                    is_fg = True
            elif glyph == "dish":
                c2 = (x - 42) * (x - 42) + (y - 44) * (y - 44)
                if 190 <= c2 <= 320 and x <= 46 and y <= 48:
                    is_fg = True
                elif 38 <= x <= 46 and 38 <= y <= 46:
                    is_hi = True
                elif (x - 42) * (x - 42) + (y - 22) * (y - 22) <= 22:
                    is_hi = True
            elif glyph == "boot":
                for by in (18, 32, 46):
                    if 16 <= x <= 55 and by <= y <= by + 9:
                        is_fg = True if by != 32 else False
                        if by == 32:
                            is_hi = True
            elif glyph == "backup":
                if 16 <= x <= 55 and 38 <= y <= 54 and (x <= 20 or x >= 51 or y >= 50):
                    is_fg = True
                elif (33 <= x <= 38 and 16 <= y <= 36) or (25 <= x <= 46 and 30 <= y <= 35 and abs(x - 35) <= (42 - y)):
                    is_hi = True
            elif glyph == "ball":
                c2 = (x - 36) * (x - 36) + (y - 36) * (y - 36)
                if 260 <= c2 <= 420 or c2 <= 64 or (abs(x - 36) <= 2 and 16 <= y <= 56) or (abs(y - 36) <= 2 and 16 <= x <= 56):
                    is_fg = True
            elif glyph == "sub":
                if 14 <= x <= 57 and 18 <= y <= 48 and (x in (14, 15, 56, 57) or y in (18, 19, 47, 48)):
                    is_fg = True
                elif 20 <= x <= 50 and (26 <= y <= 29 or 36 <= y <= 39):
                    is_hi = True
            elif glyph == "crash":
                if 32 <= x <= 39 and 16 <= y <= 55 or (16 <= x <= 55 and 32 <= y <= 39):
                    is_fg = True
            elif glyph == "clean":
                if (18 <= x <= 53 and 34 <= y <= 37) or (34 <= x <= 37 and 18 <= y <= 53) or (abs(x - y) <= 2 and 20 <= x <= 51):
                    is_hi = True
            elif glyph == "care":
                if (16 <= x <= 26 and 36 <= y <= 39) or (26 <= x <= 34 and abs((y - 36) + (x - 26) * 2) <= 2) or (34 <= x <= 42 and abs((y - 20) - (x - 34) * 3) <= 2) or (42 <= x <= 55 and 36 <= y <= 39):
                    is_hi = True
            elif glyph == "qr":
                for qx, qy in ((16, 16), (40, 16), (16, 40)):
                    if qx <= x <= qx + 16 and qy <= y <= qy + 16 and (x <= qx + 3 or x >= qx + 13 or y <= qy + 3 or y >= qy + 13 or (qx + 6 <= x <= qx + 10 and qy + 6 <= y <= qy + 10)):
                        is_fg = True
                if 42 <= x <= 54 and 42 <= y <= 54:
                    is_hi = True
            elif glyph == "all":
                for gy in (18, 31, 44):
                    for gx in (18, 31, 44):
                        if gx <= x <= gx + 9 and gy <= y <= gy + 9:
                            is_fg = True
            else:
                if (16 <= x <= 55 and 20 <= y <= 52 and (x <= 19 or x >= 52 or y <= 23 or y >= 49)) or (26 <= x <= 45 and 31 <= y <= 41):
                    is_fg = True
            if is_fg:
                pr, pg, pb = white
            elif is_hi:
                pr, pg, pb = hi_rgb
            row.extend(struct.pack("!BBBB", max(0, min(255, pr)), max(0, min(255, pg)), max(0, min(255, pb)), 255))
        rows.append(bytes(row))
    raw_img = b"".join(rows)
    ihdr = struct.pack("!IIBBBBB", sz, sz, 8, 6, 0, 0, 0)
    png = (
        b"\x89PNG\r\n\x1a\n"
        + _png_chunk(b"IHDR", ihdr)
        + _png_chunk(b"IDAT", zlib.compress(raw_img, 6))
        + _png_chunk(b"IEND", b"")
    )
    with open(out_path, "wb") as f:
        f.write(png)


def ensure_grid_icons():
    global _GRID_ICON_READY
    marker = os.path.join(GRID_ICON_DIR, "v620.ok")
    if _GRID_ICON_READY and os.path.exists(marker):
        return True
    try:
        if not os.path.isdir(GRID_ICON_DIR):
            os.makedirs(GRID_ICON_DIR)
        if os.path.exists(marker):
            _GRID_ICON_READY = True
            return True
        for key, (bg_rgb, hi_rgb, glyph) in _ICON_THEMES.items():
            out_p = os.path.join(GRID_ICON_DIR, "%s.png" % key)
            _render_grid_icon_png(bg_rgb, hi_rgb, glyph, out_p, 96)
        with open(marker, "w") as f:
            f.write(PLUGIN_VERSION)
        _GRID_ICON_READY = True
        return True
    except Exception:
        return False


def get_grid_icon_path(key, mode="categories", item=None):
    ensure_grid_icons()
    if mode == "plugins" and isinstance(item, dict):
        if item.get("id") in INTERACTIVE_AUTO_PICON_IDS:
            cand = os.path.join(GRID_ICON_DIR, "__auto_picons__.png")
            if os.path.exists(cand):
                return cand
        cid = to_e2_str(item.get("category", ""))
        cand = os.path.join(GRID_ICON_DIR, "%s.png" % cid)
        if os.path.exists(cand):
            return cand
    if mode == "crash_doctor":
        cand = os.path.join(GRID_ICON_DIR, "__crash_doctor__.png")
        if os.path.exists(cand):
            return cand
    if mode == "orphan_cleaner":
        cand = os.path.join(GRID_ICON_DIR, "__orphan_cleaner__.png")
        if os.path.exists(cand):
            return cand
    if mode in ("doctor_list",):
        cand = os.path.join(GRID_ICON_DIR, "doctor.png")
        if os.path.exists(cand):
            return cand
    if mode in ("uninstall_menu", "uninstall_list"):
        cand = os.path.join(GRID_ICON_DIR, "uninstall.png")
        if os.path.exists(cand):
            return cand
    if mode in ("image_brands", "image_boxes", "image_builds"):
        cand = os.path.join(GRID_ICON_DIR, "images.png")
        if os.path.exists(cand):
            return cand
    cand = os.path.join(GRID_ICON_DIR, "%s.png" % to_e2_str(key))
    if os.path.exists(cand):
        return cand
    fallback = os.path.join(GRID_ICON_DIR, "all.png")
    return fallback if os.path.exists(fallback) else os.path.join(PLUGIN_DIR, "plugin.png")


def detect_installed_image_name():
    global _IMAGE_NAME_CACHE
    if _IMAGE_NAME_CACHE:
        return _IMAGE_NAME_CACHE
    try:
        if os.path.exists("/etc/image-version"):
            kv = {}
            with open("/etc/image-version", "r") as f:
                for ln in f:
                    if "=" in ln:
                        k, v = ln.split("=", 1)
                        kv[k.strip().lower()] = v.strip().strip('"')
            distro = kv.get("distro") or kv.get("box_type") or ""
            ver = kv.get("version") or kv.get("imageversion") or ""
            if distro:
                _IMAGE_NAME_CACHE = ("%s %s" % (distro.upper() if len(distro) <= 4 else distro.capitalize(), ver)).strip()
                return _IMAGE_NAME_CACHE
        if os.path.exists("/etc/issue"):
            txt = open("/etc/issue", "r").read().splitlines()[0]
            txt = re.sub(r"\\[a-zA-Z]", "", txt).strip()
            if txt:
                _IMAGE_NAME_CACHE = txt[:28]
                return _IMAGE_NAME_CACHE
    except Exception:
        pass
    _IMAGE_NAME_CACHE = BOX_IMAGE_ID.upper()
    return _IMAGE_NAME_CACHE


def get_cached_lan_ip():
    now = time.time()
    if _LAN_IP_CACHE["ip"] and (now - _LAN_IP_CACHE["ts"]) < 30.0:
        return _LAN_IP_CACHE["ip"]
    ip = get_lan_ip()
    _LAN_IP_CACHE["ip"] = ip
    _LAN_IP_CACHE["ts"] = now
    return ip


def _net_probe_worker():
    ok = False
    for host, port in (("1.1.1.1", 443), ("8.8.8.8", 53)):
        s = None
        try:
            s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
            s.settimeout(1.5)
            s.connect((host, port))
            ok = True
            break
        except Exception:
            pass
        finally:
            if s is not None:
                try:
                    s.close()
                except Exception:
                    pass
    _NET_STATUS_CACHE["state"] = "Online" if ok else "Offline"
    _NET_STATUS_CACHE["ts"] = time.time()
    _NET_STATUS_CACHE["inflight"] = False


def refresh_internet_status_async(force=False):
    now = time.time()
    if _NET_STATUS_CACHE["inflight"]:
        return
    if not force and _NET_STATUS_CACHE["ts"] > 0 and (now - _NET_STATUS_CACHE["ts"]) < 45.0:
        return
    _NET_STATUS_CACHE["inflight"] = True
    try:
        th = threading.Thread(target=_net_probe_worker)
        th.daemon = True
        th.start()
    except Exception:
        _NET_STATUS_CACHE["inflight"] = False


def get_internet_status_label():
    return _NET_STATUS_CACHE.get("state", "Checking")


def wrap_exec_command(raw_cmd, title="Execution Task", allow_restart=False):
    safe_title = to_e2_str(title).replace('"', "'")
    if IS_DREAMOS:
        prep = "dpkg --configure -a >/dev/null 2>&1 || true"
    else:
        prep = "rm -f /var/run/opkg.lock >/dev/null 2>&1 || true"
    if allow_restart:
        guard = ""
    else:
        guard = (
            'SB=/tmp/mizou_safe_bin; REAL_P="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"; '
            'mkdir -p "$SB"; '
            'printf '#!/bin/sh\nfor a in "$@"; do case "$a" in *enigma2*) echo "[mizou1984] Deferred GUI restart cleanly to Store completion prompt."; exit 0;; esac; done\nPATH="%s" exec killall "$@"\n' "$REAL_P" > "$SB/killall"; '
            'printf '#!/bin/sh\ncase "$1" in 3|4|6) echo "[mizou1984] Deferred init $1 cleanly to Store completion prompt."; exit 0;; esac\nPATH="%s" exec "$(basename "$0")" "$@"\n' "$REAL_P" > "$SB/init"; '
            'cp "$SB/init" "$SB/telinit"; '
            'printf '#!/bin/sh\nif echo " $* " | grep -qE "enigma2" && echo " $* " | grep -qE " (stop|restart|start|reload) "; then echo "[mizou1984] Deferred systemctl enigma2 cleanly to Store completion prompt."; exit 0; fi\nPATH="%s" exec systemctl "$@"\n' "$REAL_P" > "$SB/systemctl"; '
            'printf '#!/bin/sh\necho "[mizou1984] Prevented premature reboot during plugin install."; exit 0\n' > "$SB/reboot"; '
            'cp "$SB/reboot" "$SB/poweroff"; cp "$SB/reboot" "$SB/shutdown"; '
            'chmod 755 "$SB/killall" "$SB/init" "$SB/telinit" "$SB/systemctl" "$SB/reboot" "$SB/poweroff" "$SB/shutdown"; '
            'export PATH="$SB:$REAL_P"; '
        )
    return (
        'exec 2>&1; '
        'echo "============================================================"; '
        'echo "[mizou1984] %s"; '
        'echo "============================================================"; '
        '%s'
        '%s; '
        '%s; '
        'RES=$?; sync; '
        'echo "------------------------------------------------------------"; '
        'echo "[mizou1984] Finished with exit code: $RES"; '
        'exit $RES'
    ) % (safe_title, guard, prep, raw_cmd)


def _snp_norm_name(name):
    txt = to_e2_str(name).lower().replace("&", "and").replace("+", "plus").replace("*", "star")
    return re.sub(r"[^a-z0-9]", "", txt)


def scan_receiver_satellites():
    sat_names = {}
    if os.path.exists("/etc/tuxbox/satellites.xml"):
        try:
            with open("/etc/tuxbox/satellites.xml", "rb") as f:
                xml_txt = to_e2_str(f.read().decode("utf-8", "ignore"))
            for tag in re.findall(r"<sat\s+[^>]+>", xml_txt):
                m_name = re.search(r'name="([^"]+)"', tag)
                m_pos = re.search(r'position="(-?\d+)"', tag)
                if m_name and m_pos:
                    pos = int(m_pos.group(1))
                    code = ("%.1fW" % (abs(pos) / 10.0)) if pos < 0 else ("%.1fE" % (pos / 10.0))
                    sat_names[code] = m_name.group(1).strip()
        except Exception:
            pass

    sats = {}
    def _add_service(sid_s, ns_s, tsid_s, onid_s, stype_s, ch_name):
        try:
            sid_i = int(sid_s, 16)
            ns_i = int(ns_s, 16)
            tsid_i = int(tsid_s, 16)
            onid_i = int(onid_s, 16)
            type_i = int(stype_s, 10)
        except Exception:
            return
        if type_i <= 0:
            return
        orb_raw = (ns_i >> 16) & 0xFFFF
        if orb_raw == 0xEEEE:
            orb_code = "DVB-T"
        elif orb_raw == 0xFFFF:
            orb_code = "DVB-C"
        elif 1 <= orb_raw <= 3600:
            orb_code = ("%.1fW" % ((3600 - orb_raw) / 10.0)) if orb_raw > 1800 else ("%.1fE" % (orb_raw / 10.0))
        else:
            return
        sref = "1_0_%X_%X_%X_%X_%X_0_0_0" % (type_i, sid_i, tsid_i, onid_i, ns_i)
        alt_sref = "1_0_1_%X_%X_%X_%X_0_0_0" % (sid_i, tsid_i, onid_i, ns_i)
        cname = to_e2_str(ch_name).strip() or ("CH_%X" % sid_i)
        grp = sats.setdefault(orb_code, {
            "orb": orb_code,
            "name": sat_names.get(orb_code, ("Terrestrial DVB-T" if orb_code == "DVB-T" else ("Cable DVB-C" if orb_code == "DVB-C" else ("Satellite %s" % orb_code)))),
            "channels": [],
            "_seen": set(),
        })
        if sref not in grp["_seen"]:
            grp["_seen"].add(sref)
            grp["channels"].append([sref, alt_sref, cname, _snp_norm_name(cname), orb_code])

    if os.path.exists("/etc/enigma2/lamedb"):
        try:
            with open("/etc/enigma2/lamedb", "rb") as f:
                lines = [to_e2_str(ln.decode("utf-8", "ignore")).rstrip("\r\n") for ln in f]
            in_svc = False
            i = 0
            n = len(lines)
            while i < n:
                ln = lines[i].strip()
                if not in_svc:
                    if ln == "services":
                        in_svc = True
                    i += 1
                    continue
                if ln == "end":
                    break
                parts = ln.split(":")
                if len(parts) >= 5 and i + 1 < n:
                    _add_service(parts[0], parts[1], parts[2], parts[3], parts[4], lines[i + 1])
                    i += 3
                else:
                    i += 1
        except Exception:
            pass

    if not sats and os.path.exists("/etc/enigma2/lamedb5"):
        try:
            with open("/etc/enigma2/lamedb5", "rb") as f:
                for raw in f:
                    ln = to_e2_str(raw.decode("utf-8", "ignore")).strip()
                    if not ln.startswith("s:") or "," not in ln:
                        continue
                    head, rest = ln[2:].split(",", 1)
                    parts = head.split(":")
                    if len(parts) >= 5:
                        m_nm = re.match(r'^"([^"]*)"', rest.strip())
                        cname = m_nm.group(1) if m_nm else rest.split(",")[0].strip().strip('"')
                        _add_service(parts[0], parts[1], parts[2], parts[3], parts[4], cname)
        except Exception:
            pass

    out = []
    for k, v in sats.items():
        v.pop("_seen", None)
        if v["channels"]:
            out.append(v)
    out.sort(key=lambda d: len(d["channels"]), reverse=True)
    return out


AUTO_PICON_WORKER_PY = r'''# -*- coding: utf-8 -*-
from __future__ import print_function
import json
import os
import re
import shutil
import ssl
import struct
import subprocess
import sys
import tarfile
import zipfile
import zlib

try:
    from urllib.request import urlopen, Request
except ImportError:
    from urllib2 import urlopen, Request

FONT5X7 = {
    "A":[0x0E,0x11,0x11,0x1F,0x11,0x11,0x11],"B":[0x1E,0x11,0x11,0x1E,0x11,0x11,0x1E],
    "C":[0x0E,0x11,0x10,0x10,0x10,0x11,0x0E],"D":[0x1C,0x12,0x11,0x11,0x11,0x12,0x1C],
    "E":[0x1F,0x10,0x10,0x1E,0x10,0x10,0x1F],"F":[0x1F,0x10,0x10,0x1E,0x10,0x10,0x10],
    "G":[0x0E,0x11,0x10,0x17,0x11,0x11,0x0F],"H":[0x11,0x11,0x11,0x1F,0x11,0x11,0x11],
    "I":[0x0E,0x04,0x04,0x04,0x04,0x04,0x0E],"J":[0x07,0x02,0x02,0x02,0x02,0x12,0x0C],
    "K":[0x11,0x12,0x14,0x18,0x14,0x12,0x11],"L":[0x10,0x10,0x10,0x10,0x10,0x10,0x1F],
    "M":[0x11,0x1B,0x15,0x15,0x11,0x11,0x11],"N":[0x11,0x19,0x15,0x13,0x11,0x11,0x11],
    "O":[0x0E,0x11,0x11,0x11,0x11,0x11,0x0E],"P":[0x1E,0x11,0x11,0x1E,0x10,0x10,0x10],
    "Q":[0x0E,0x11,0x11,0x11,0x15,0x12,0x0D],"R":[0x1E,0x11,0x11,0x1E,0x14,0x12,0x11],
    "S":[0x0F,0x10,0x10,0x0E,0x01,0x01,0x1E],"T":[0x1F,0x04,0x04,0x04,0x04,0x04,0x04],
    "U":[0x11,0x11,0x11,0x11,0x11,0x11,0x0E],"V":[0x11,0x11,0x11,0x11,0x11,0x0A,0x04],
    "W":[0x11,0x11,0x11,0x15,0x15,0x1B,0x11],"X":[0x11,0x11,0x0A,0x04,0x0A,0x11,0x11],
    "Y":[0x11,0x11,0x0A,0x04,0x04,0x04,0x04],"Z":[0x1F,0x01,0x02,0x04,0x08,0x10,0x1F],
    "0":[0x0E,0x11,0x13,0x15,0x19,0x11,0x0E],"1":[0x04,0x0C,0x04,0x04,0x04,0x04,0x0E],
    "2":[0x0E,0x11,0x01,0x06,0x08,0x10,0x1F],"3":[0x1F,0x02,0x04,0x06,0x01,0x11,0x0E],
    "4":[0x02,0x06,0x0A,0x12,0x1F,0x02,0x02],"5":[0x1F,0x10,0x1E,0x01,0x01,0x11,0x0E],
    "6":[0x06,0x08,0x10,0x1E,0x11,0x11,0x0E],"7":[0x1F,0x01,0x02,0x04,0x08,0x08,0x08],
    "8":[0x0E,0x11,0x11,0x0E,0x11,0x11,0x0E],"9":[0x0E,0x11,0x11,0x0F,0x01,0x02,0x0C],
    "+":[0x00,0x04,0x04,0x1F,0x04,0x04,0x00],"-":[0x00,0x00,0x00,0x1F,0x00,0x00,0x00],
    ".":[0x00,0x00,0x00,0x00,0x00,0x0C,0x0C],":":[0x00,0x0C,0x0C,0x00,0x0C,0x0C,0x00],
    "/":[0x01,0x02,0x02,0x04,0x08,0x08,0x10],"&":[0x08,0x14,0x14,0x08,0x15,0x12,0x0D],
    " ":[0x00,0x00,0x00,0x00,0x00,0x00,0x00],
}

def _http_get_json(url):
    ctx = ssl._create_unverified_context() if hasattr(ssl, "_create_unverified_context") else None
    req = Request(url, headers={"User-Agent": "mizou1984-E2Store/6.2"})
    resp = urlopen(req, timeout=18, context=ctx) if ctx else urlopen(req, timeout=18)
    raw = resp.read()
    if isinstance(raw, bytes):
        raw = raw.decode("utf-8", "ignore")
    return json.loads(raw)

def _free_mb(path):
    try:
        d = path if os.path.isdir(path) else os.path.dirname(path) or "/"
        while d and not os.path.exists(d):
            d = os.path.dirname(d)
        st = os.statvfs(d or "/")
        return float(st.f_bavail * st.f_frsize) / (1024.0 * 1024.0)
    except Exception:
        return 0.0

def _pick_tmp_dir(dest):
    cands = []
    if dest.startswith("/media/"):
        cands.append(os.path.dirname(dest))
    for p in ("/media/hdd", "/media/usb", "/tmp"):
        if os.path.isdir(p) and p not in cands:
            cands.append(p)
    best = "/tmp"
    best_mb = -1.0
    for c in cands:
        mb = _free_mb(c)
        if mb > best_mb:
            best = c
            best_mb = mb
    td = os.path.join(best, ".mizou_picon_tmp")
    if not os.path.isdir(td):
        os.makedirs(td)
    return td

def _download_file(url, out_path):
    for args in (
        ["curl", "-fsSLk", "--connect-timeout", "25", "-o", out_path, url],
        ["wget", "--no-check-certificate", "-q", "-O", out_path, url],
    ):
        try:
            rc = subprocess.call(args)
            if rc == 0 and os.path.exists(out_path) and os.path.getsize(out_path) > 10000:
                return True
        except Exception:
            pass
    try:
        ctx = ssl._create_unverified_context() if hasattr(ssl, "_create_unverified_context") else None
        req = Request(url, headers={"User-Agent": "mizou1984-E2Store/6.2"})
        resp = urlopen(req, timeout=45, context=ctx) if ctx else urlopen(req, timeout=45)
        with open(out_path, "wb") as wf:
            while True:
                blk = resp.read(65536)
                if not blk:
                    break
                wf.write(blk)
        return os.path.exists(out_path) and os.path.getsize(out_path) > 10000
    except Exception:
        return False

def _norm_snp(name):
    return re.sub(r"[^a-z0-9]", "", name.lower().replace("&", "and").replace("+", "plus").replace("*", "star"))

def _chunk(ctype, data):
    return struct.pack("!I", len(data)) + ctype + data + struct.pack("!I", zlib.crc32(ctype + data) & 0xFFFFFFFF)

_TPL_CACHE = {}

def _build_badge_template(accent):
    w, h = 220, 132
    buf = bytearray(w * h * 4)
    r_out = 16
    for y in range(h):
        dy = (r_out - y) if y < r_out else ((y - (h - 1 - r_out)) if y >= h - r_out else 0)
        shade = 1.0 - 0.25 * (float(y) / float(h))
        br = int(14 * shade)
        bg = int(24 * shade)
        bb = int(42 * shade)
        row_off = y * w * 4
        for x in range(w):
            dx = (r_out - x) if x < r_out else ((x - (w - 1 - r_out)) if x >= w - r_out else 0)
            d2 = dx * dx + dy * dy
            off = row_off + x * 4
            if d2 > r_out * r_out:
                buf[off] = 0; buf[off+1] = 0; buf[off+2] = 0; buf[off+3] = 0
                continue
            if y < 6 or x < 2 or x >= w - 2 or y >= h - 2 or d2 > (r_out - 2) * (r_out - 2):
                buf[off] = accent[0]; buf[off+1] = accent[1]; buf[off+2] = accent[2]; buf[off+3] = 255
            else:
                buf[off] = br; buf[off+1] = bg; buf[off+2] = bb; buf[off+3] = 255
    return bytes(buf)

def _draw_text(buf, text, y0, scale, color):
    w, h = 220, 132
    txt = "".join([c if c in FONT5X7 else " " for c in text.upper()])
    if not txt:
        return
    char_w = 6 * scale
    total_w = len(txt) * char_w - scale
    x0 = max(10, (w - total_w) // 2)
    cr, cg, cb = color
    for idx, ch in enumerate(txt):
        gx0 = x0 + idx * char_w
        if gx0 + 5 * scale >= w - 6:
            break
        glyph = FONT5X7.get(ch, FONT5X7[" "])
        for row_i, bits in enumerate(glyph):
            for col_i in range(5):
                if (bits >> (4 - col_i)) & 1:
                    for sy in range(scale):
                        py = y0 + row_i * scale + sy
                        if py < 0 or py >= h:
                            continue
                        for sx in range(scale):
                            px = gx0 + col_i * scale + sx
                            if 0 <= px < w:
                                off = (py * w + px) * 4
                                buf[off] = cr; buf[off+1] = cg; buf[off+2] = cb; buf[off+3] = 255

def _render_fallback_picon(ch_name, orb, out_path):
    key = orb[:4]
    if "W" in orb:
        accent = (56, 189, 248)
    elif "13.0" in orb:
        accent = (52, 211, 153)
    elif "19.2" in orb:
        accent = (251, 191, 36)
    else:
        accent = (192, 132, 252)
    tpl = _TPL_CACHE.get(key)
    if tpl is None:
        tpl = _build_badge_template(accent)
        _TPL_CACHE[key] = tpl
    buf = bytearray(tpl)
    clean = re.sub(r"[^A-Z0-9 .:/&+-]", " ", ch_name.upper()).strip()
    clean = re.sub(r"\s+", " ", clean) or "CHANNEL"
    if len(clean) <= 10:
        _draw_text(buf, clean, 38, 3, (248, 250, 252))
    else:
        mid = clean[:14].rfind(" ")
        if mid < 4:
            line1, line2 = clean[:12], clean[12:24]
        else:
            line1, line2 = clean[:mid], clean[mid+1:mid+15]
        _draw_text(buf, line1.strip(), 24, 2, (248, 250, 252))
        if line2.strip():
            _draw_text(buf, line2.strip(), 50, 2, (226, 232, 240))
    _draw_text(buf, orb, 94, 2, accent)
    w, h = 220, 132
    stride = w * 4
    raw = b"".join([b"\x00" + bytes(buf[r * stride:(r + 1) * stride]) for r in range(h)])
    ihdr = struct.pack("!IIBBBBB", w, h, 8, 6, 0, 0, 0)
    png = b"\x89PNG\r\n\x1a\n" + _chunk(b"IHDR", ihdr) + _chunk(b"IDAT", zlib.compress(raw, 1)) + _chunk(b"IEND", b"")
    with open(out_path, "wb") as f:
        f.write(png)

def main():
    job_path = sys.argv[1] if len(sys.argv) > 1 else "/tmp/mizou1984_picon_job.json"
    with open(job_path, "r") as f:
        job = json.load(f)
    targets = job.get("targets", [])
    style = job.get("style", "dark.on.transparent")
    use_fallback = bool(job.get("fallback", True))
    dest = job.get("dest", "/usr/share/enigma2/picon")
    if not os.path.isdir(dest):
        os.makedirs(dest)
    print("[AutoPicon] Target Satellites: %s (%d channels)" % (", ".join(job.get("sats", [])), len(targets)))
    print("[AutoPicon] Output Directory : %s" % dest)
    sys.stdout.flush()

    exact_map = {}
    alt_map = {}
    snp_map = {}
    all_targets = {}
    for sref, alt_sref, cname, snp, orb in targets:
        all_targets[sref] = (cname, orb)
        exact_map.setdefault(sref + ".png", []).append(sref)
        alt_map.setdefault(alt_sref + ".png", []).append(sref)
        if snp:
            snp_map.setdefault(snp + ".png", []).append(sref)
    matched = set()
    tmp_dir = _pick_tmp_dir(dest)

    try:
        if style != "offline_only":
            # Stage 1: Official github.com/picons/picons Release
            try:
                print("[AutoPicon] Fetching latest release from github.com/picons/picons...")
                sys.stdout.flush()
                rels = _http_get_json("https://api.github.com/repos/picons/picons/releases?per_page=12")
                asset_url, asset_name = "", ""
                for rel in rels:
                    for a in rel.get("assets", []):
                        nm = a.get("name", "")
                        if nm.startswith("srp-full.220x132") and style in nm and nm.endswith(".tar.xz"):
                            asset_url = a.get("browser_download_url", "")
                            asset_name = nm
                            break
                    if asset_url:
                        break
                if asset_url:
                    xz_path = os.path.join(tmp_dir, "srp_pack.tar.xz")
                    print("[AutoPicon] Downloading %s ..." % asset_name)
                    sys.stdout.flush()
                    if _download_file(asset_url, xz_path):
                        tar_path = xz_path
                        rmode = "r:xz"
                        try:
                            tf = tarfile.open(xz_path, "r:xz")
                        except Exception:
                            tar_path = os.path.join(tmp_dir, "srp_pack.tar")
                            subprocess.call("xz -dc '%s' > '%s' 2>/dev/null || unxz -c '%s' > '%s'" % (xz_path, tar_path, xz_path, tar_path), shell=True)
                            tf = tarfile.open(tar_path, "r:")
                            rmode = "r:"
                        link_need = {}
                        direct_need = {}
                        for m in tf:
                            bname = os.path.basename(m.name)
                            srefs = exact_map.get(bname) or alt_map.get(bname)
                            if not srefs:
                                continue
                            if m.isfile():
                                direct_need.setdefault(m.name, []).extend(srefs)
                            elif m.islnk() or m.issym():
                                target_name = m.linkname.lstrip("./")
                                link_need.setdefault(target_name, []).extend(srefs)
                                link_need.setdefault(os.path.basename(target_name), []).extend(srefs)
                        tf.close()
                        tf2 = tarfile.open(tar_path, rmode)
                        c_stage1 = 0
                        for m in tf2:
                            if not m.isfile():
                                continue
                            slist = []
                            if m.name in direct_need:
                                slist.extend(direct_need[m.name])
                            m_clean = m.name.lstrip("./")
                            if m_clean in link_need:
                                slist.extend(link_need[m_clean])
                            elif os.path.basename(m.name) in link_need:
                                slist.extend(link_need[os.path.basename(m.name)])
                            if slist:
                                fo = tf2.extractfile(m)
                                if fo is not None:
                                    blob = fo.read()
                                    for sr in slist:
                                        if sr not in matched:
                                            with open(os.path.join(dest, sr + ".png"), "wb") as wf:
                                                wf.write(blob)
                                            matched.add(sr)
                                            c_stage1 += 1
                        tf2.close()
                        print("[AutoPicon] [picons/picons] Installed %d matched satellite picons!" % c_stage1)
                        sys.stdout.flush()
            except Exception as e:
                print("[AutoPicon] picons/picons warning: %s" % e)

            # Stage 2: PanelAIO Picony.zip Supplement (for regional sats e.g. Nilesat/Badr/HotBird)
            if len(matched) < len(targets):
                try:
                    zip_path = os.path.join(tmp_dir, "picony.zip")
                    print("[AutoPicon] Checking OliOli2013/PanelAIO Picony.zip for remaining %d channels..." % (len(targets) - len(matched)))
                    sys.stdout.flush()
                    if _download_file("https://raw.githubusercontent.com/OliOli2013/PanelAIO-Plugin/main/Picony.zip", zip_path):
                        c_stage2 = 0
                        with zipfile.ZipFile(zip_path, "r") as zf:
                            for entry in zf.namelist():
                                if not entry.lower().endswith(".png"):
                                    continue
                                bname = os.path.basename(entry)
                                slist = exact_map.get(bname) or alt_map.get(bname) or snp_map.get(_norm_snp(os.path.splitext(bname)[0]) + ".png")
                                if not slist:
                                    continue
                                todo = [sr for sr in slist if sr not in matched]
                                if todo:
                                    blob = zf.read(entry)
                                    for sr in todo:
                                        with open(os.path.join(dest, sr + ".png"), "wb") as wf:
                                            wf.write(blob)
                                        matched.add(sr)
                                        c_stage2 += 1
                        print("[AutoPicon] [PanelAIO Picony.zip] Matched +%d additional picons!" % c_stage2)
                        sys.stdout.flush()
                except Exception as e:
                    print("[AutoPicon] PanelAIO warning: %s" % e)

        # Stage 3: Smart Crisp 220x132 Badge Generator for Remaining Channels
        if use_fallback and len(matched) < len(targets):
            rem = [sr for sr in all_targets if sr not in matched]
            print("[AutoPicon] Generating crisp 220x132 channel badges for %d remaining channels..." % len(rem))
            sys.stdout.flush()
            c_gen = 0
            for sr in rem:
                cname, orb = all_targets[sr]
                _render_fallback_picon(cname, orb, os.path.join(dest, sr + ".png"))
                matched.add(sr)
                c_gen += 1
                if c_gen % 250 == 0:
                    print("[AutoPicon] Generated %d / %d badges..." % (c_gen, len(rem)))
                    sys.stdout.flush()
            print("[AutoPicon] Badge fallback generated: %d PNGs!" % c_gen)

        try:
            subprocess.call('wget -qO- "http://127.0.0.1/web/servicelistreload?mode=0" >/dev/null 2>&1 || true', shell=True)
        except Exception:
            pass
        print("[AutoPicon] COMPLETE! Total Picons Ready: %d / %d in %s" % (len(matched), len(targets), dest))
    finally:
        shutil.rmtree(tmp_dir, ignore_errors=True)

if __name__ == "__main__":
    main()
'''


def build_batch_install_cmd(plugins):
    cmds = []
    if IS_DREAMOS:
        cmds.append("(apt-get update 2>&1 || true)")
    else:
        cmds.append("(opkg update 2>&1 || true)")
    total = len(plugins)
    for idx, p in enumerate(plugins):
        register_installed_plugin(p["id"])
        pname = to_e2_str(p.get("name", p.get("id", ""))).replace('"', "'")
        pcmd = p["cmd_dpkg"] if IS_DREAMOS else p["cmd_opkg"]
        cmds.append('echo "============================================================"')
        cmds.append('echo "[BATCH %d/%d] Installing: %s"' % (idx + 1, total, pname))
        cmds.append('echo "============================================================"')
        cmds.append("(%s) || echo '[WARN] Step %d failed, continuing safely...'" % (pcmd, idx + 1))
    cmds.append('echo "[mizou1984] BATCH INSTALL COMPLETE (%d items)!"' % total)
    return "; ".join(cmds)


def build_batch_remove_cmd(items):
    cmds = []
    total = len(items)
    for idx, it in enumerate(items):
        nm = to_e2_str(it.get("name", "")).replace('"', "'")
        rcmd = build_remove_command(it)
        cmds.append('echo "============================================================"')
        cmds.append('echo "[BATCH REMOVE %d/%d] %s"' % (idx + 1, total, nm))
        cmds.append('echo "============================================================"')
        cmds.append("(%s) || true" % rcmd)
    cmds.append('echo "[mizou1984] BATCH UNINSTALL COMPLETE (%d items)!"' % total)
    return "; ".join(cmds)


_ANSI_RE = re.compile(r"\x1b\[[0-9;?]*[A-Za-z]")


class MizouExecJobManager(object):
    def __init__(self):
        self.running = False
        self.finished = False
        self.retval = 0
        self.title = ""
        self.lines = []
        self._partial = ""
        self.version = 0
        self.container = None
        self.viewer = None
        self.callback = None
        self.session = None
        self.hidden_to_tv = False

    def get_lines(self):
        out = list(self.lines)
        if self._partial:
            out.append(self._partial)
        return out[-400:]

    def get_text(self):
        return "\n".join(self.get_lines()[-320:])

    def _append_chunk(self, chunk):
        txt = to_e2_str(chunk.decode("utf-8", "ignore") if isinstance(chunk, bytes) else chunk)
        if not txt:
            return
        txt = _ANSI_RE.sub("", txt)
        txt = txt.replace("\r\n", "\n")
        for ch in txt:
            if ch == "\n":
                self.lines.append(self._partial)
                self._partial = ""
            elif ch == "\r":
                if self._partial:
                    if self.lines and not self.lines[-1].startswith("[mizou1984]") and not self.lines[-1].startswith("===="):
                        self.lines[-1] = self._partial
                    else:
                        self.lines.append(self._partial)
                    self._partial = ""
            else:
                self._partial += ch
        if len(self.lines) > 450:
            self.lines = self.lines[-450:]
        self.version += 1
        if self.viewer is not None:
            try:
                self.viewer.onJobOutput()
            except Exception:
                pass

    def _on_done(self, retval=0):
        if self._partial:
            self.lines.append(self._partial)
            self._partial = ""
        self.running = False
        self.finished = True
        self.retval = int(retval or 0)
        self.container = None
        if self.retval == 0:
            self.lines.append("============================================================")
            self.lines.append("[ OK ]  COMPLETED SUCCESSFULLY!")
            self.lines.append("============================================================")
        else:
            self.lines.append("[ ! ]  FINISHED WITH EXIT CODE: %d" % self.retval)
        self.version += 1
        try:
            with open("/tmp/mizou1984_exec.log", "w") as f:
                f.write("\n".join(self.lines))
        except Exception:
            pass
        if self.viewer is not None:
            try:
                self.viewer.onJobOutput()
                self.viewer.onJobFinished(self.retval)
            except Exception:
                pass
        elif self.hidden_to_tv and self.session is not None:
            self.hidden_to_tv = False
            try:
                if self.retval == 0:
                    msg = "[ OK ]  %s\n\nOK — Installation / Task Completed Successfully!" % self.title
                    mtype = MessageBox.TYPE_INFO
                else:
                    msg = "[ ! ]  %s\n\nFinished with Exit Code: %d" % (self.title, self.retval)
                    mtype = MessageBox.TYPE_WARNING
                self.session.open(MessageBox, msg, mtype, timeout=6)
            except Exception:
                pass
        if self.callback is not None:
            cb = self.callback
            self.callback = None
            try:
                cb(self.retval)
            except Exception:
                pass

    def start(self, title, raw_cmd, callback=None, session=None, allow_restart=False):
        self.title = to_e2_str(title)
        self.running = True
        self.finished = False
        self.retval = 0
        self.hidden_to_tv = False
        self._partial = ""
        if session is not None:
            self.session = session
        self.lines = [
            "[mizou1984] Starting: %s" % self.title,
            "------------------------------------------------------------",
        ]
        self.version += 1
        self.callback = callback
        wrapped = wrap_exec_command(raw_cmd, title, allow_restart=allow_restart)
        if eConsoleAppContainer is not None:
            try:
                self.container = eConsoleAppContainer()
                try:
                    self.container.dataAvail.append(self._append_chunk)
                    if hasattr(self.container, "stderrAvail"):
                        self.container.stderrAvail.append(self._append_chunk)
                    self.container.appClosed.append(self._on_done)
                except Exception:
                    self.container.dataAvail_conn = self.container.dataAvail.connect(self._append_chunk)
                    if hasattr(self.container, "stderrAvail"):
                        self.container.stderrAvail_conn = self.container.stderrAvail.connect(self._append_chunk)
                    self.container.appClosed_conn = self.container.appClosed.connect(self._on_done)
                self.container.execute(wrapped)
                return
            except Exception:
                pass
        def _sub_worker():
            rc = 0
            try:
                proc = subprocess.Popen(["/bin/sh", "-c", wrapped], stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
                if proc.stdout is not None:
                    while True:
                        line = proc.stdout.readline()
                        if not line and proc.poll() is not None:
                            break
                        if line:
                            self._append_chunk(line)
                rc = proc.wait()
            except Exception as e:
                self._append_chunk(str(e) + "\n")
                rc = 1
            self._on_done(rc)
        th = threading.Thread(target=_sub_worker)
        th.daemon = True
        th.start()


EXEC_JOB_MGR = MizouExecJobManager()


class Mizou1984Console(Screen):
    def __init__(self, session, title="Installing / Running", raw_cmd=None, theme_id="midnight_cyan", job_callback=None, attach_only=False, allow_restart=False):
        t = PANEL_THEMES.get(theme_id, PANEL_THEMES["midnight_cyan"])
        if DESKTOP_WIDTH >= 1900:
            self.max_cols = 104
            self.visible_lines = 19
            self.skin = (
                '<screen name="Mizou1984Console" position="120,76" size="1680,928" flags="wfNoBorder" backgroundColor="' + t["bg"] + '">'
                '<eLabel position="0,0" size="1680,928" backgroundColor="' + t["border"] + '" zPosition="0" />'
                '<eLabel position="2,2" size="1676,924" backgroundColor="' + t["panel"] + '" zPosition="1" />'
                '<eLabel position="2,2" size="1676,78" backgroundColor="' + t["bar"] + '" zPosition="2" />'
                '<eLabel position="2,80" size="1676,3" backgroundColor="' + t["accent_light"] + '" zPosition="3" />'
                '<widget name="title" position="28,16" size="1220,48" font="Regular;30" foregroundColor="' + t["text"] + '" backgroundColor="' + t["bar"] + '" transparent="1" zPosition="4" />'
                '<widget name="badge" position="1260,20" size="390,40" font="Regular;24" halign="right" foregroundColor="#34d399" backgroundColor="' + t["bar"] + '" transparent="1" zPosition="4" />'
                '<eLabel position="28,94" size="1624,668" backgroundColor="' + t["bg"] + '" zPosition="2" />'
                '<widget name="text" position="44,104" size="1592,648" font="Regular;22" foregroundColor="' + t["text"] + '" backgroundColor="' + t["bg"] + '" transparent="1" valign="top" halign="left" zPosition="4" />'
                '<widget name="ok_banner" position="28,772" size="1624,58" font="Regular;28" halign="center" valign="center" foregroundColor="#34d399" backgroundColor="' + t["bar"] + '" zPosition="4" />'
                '<eLabel position="2,844" size="1676,82" backgroundColor="' + t["bar"] + '" zPosition="2" />'
                '<widget name="key_red" position="36,858" size="380,52" font="Regular;24" halign="center" valign="center" foregroundColor="#f87171" backgroundColor="' + t["panel"] + '" zPosition="3" />'
                '<widget name="key_yellow" position="444,858" size="560,52" font="Regular;24" halign="center" valign="center" foregroundColor="#fbbf24" backgroundColor="' + t["panel"] + '" zPosition="3" />'
                '<widget name="hint" position="1024,858" size="620,52" font="Regular;20" halign="right" valign="center" foregroundColor="' + t["muted"] + '" backgroundColor="' + t["bar"] + '" transparent="1" zPosition="3" />'
                '</screen>'
            )
        else:
            self.max_cols = 76
            self.visible_lines = 16
            self.skin = (
                '<screen name="Mizou1984Console" position="60,44" size="1160,632" flags="wfNoBorder" backgroundColor="' + t["bg"] + '">'
                '<eLabel position="0,0" size="1160,632" backgroundColor="' + t["border"] + '" zPosition="0" />'
                '<eLabel position="2,2" size="1156,628" backgroundColor="' + t["panel"] + '" zPosition="1" />'
                '<eLabel position="2,2" size="1156,56" backgroundColor="' + t["bar"] + '" zPosition="2" />'
                '<eLabel position="2,58" size="1156,2" backgroundColor="' + t["accent_light"] + '" zPosition="3" />'
                '<widget name="title" position="18,10" size="820,36" font="Regular;21" foregroundColor="' + t["text"] + '" backgroundColor="' + t["bar"] + '" transparent="1" zPosition="4" />'
                '<widget name="badge" position="850,14" size="290,28" font="Regular;17" halign="right" foregroundColor="#34d399" backgroundColor="' + t["bar"] + '" transparent="1" zPosition="4" />'
                '<eLabel position="18,66" size="1124,444" backgroundColor="' + t["bg"] + '" zPosition="2" />'
                '<widget name="text" position="28,74" size="1104,428" font="Regular;17" foregroundColor="' + t["text"] + '" backgroundColor="' + t["bg"] + '" transparent="1" valign="top" halign="left" zPosition="4" />'
                '<widget name="ok_banner" position="18,516" size="1124,44" font="Regular;19" halign="center" valign="center" foregroundColor="#34d399" backgroundColor="' + t["bar"] + '" zPosition="4" />'
                '<eLabel position="2,568" size="1156,62" backgroundColor="' + t["bar"] + '" zPosition="2" />'
                '<widget name="key_red" position="24,578" size="260,40" font="Regular;17" halign="center" valign="center" foregroundColor="#f87171" backgroundColor="' + t["panel"] + '" zPosition="3" />'
                '<widget name="key_yellow" position="304,578" size="390,40" font="Regular;17" halign="center" valign="center" foregroundColor="#fbbf24" backgroundColor="' + t["panel"] + '" zPosition="3" />'
                '<widget name="hint" position="710,578" size="426,40" font="Regular;15" halign="right" valign="center" foregroundColor="' + t["muted"] + '" backgroundColor="' + t["bar"] + '" transparent="1" zPosition="3" />'
                '</screen>'
            )
        Screen.__init__(self, session)
        self.raw_cmd = raw_cmd
        self.job_title = title
        self.attach_only = attach_only
        self.allow_restart = allow_restart
        self.job_callback = job_callback
        self.scroll_offset = 0
        self.auto_follow = True
        self._wrapped_lines = []
        self._last_ver = -1
        self._done_shown = False
        self["title"] = Label(title)
        self["badge"] = Label("INSTALLING / RUNNING...")
        self["text"] = Label("")
        self["ok_banner"] = Label("Installing / Running...  Press YELLOW or EXIT to Hide All & Watch TV")
        self["key_red"] = Label("RED: Back to Store")
        self["key_yellow"] = Label("YELLOW / EXIT: Hide All (Watch TV)")
        self["hint"] = Label("UP/DOWN: Scroll Log  |  Live Output")
        self["actions"] = ActionMap(
            ["OkCancelActions", "ColorActions", "DirectionActions", "WizardActions"],
            {
                "ok": self.onOkPressed,
                "cancel": self.onExitPressed,
                "back": self.onExitPressed,
                "red": self.closeToStore,
                "yellow": self.hideToWatchTV,
                "up": self.onScrollUp,
                "down": self.onScrollDown,
                "left": self.onPageUp,
                "right": self.onPageDown,
            },
            -2,
        )
        self.pollTimer = None
        try:
            self.pollTimer = eTimer()
            try:
                self.pollTimer.callback.append(self._onPollTick)
            except Exception:
                self.pollTimer.timeout.connect(self._onPollTick)
        except Exception:
            self.pollTimer = None
        EXEC_JOB_MGR.viewer = self
        EXEC_JOB_MGR.session = session
        EXEC_JOB_MGR.hidden_to_tv = False
        self.onClose.append(self._detachViewer)
        self.onLayoutFinish.append(self.startOrAttach)

    def _detachViewer(self):
        try:
            if self.pollTimer is not None:
                self.pollTimer.stop()
        except Exception:
            pass
        if EXEC_JOB_MGR.viewer is self:
            EXEC_JOB_MGR.viewer = None

    def _onPollTick(self):
        if EXEC_JOB_MGR.version != self._last_ver:
            self.onJobOutput()
        if EXEC_JOB_MGR.finished and not self._done_shown:
            self.onJobFinished(EXEC_JOB_MGR.retval)

    def _wrap_raw_lines(self, raw_lines):
        wrapped = []
        cols = self.max_cols
        for ln in raw_lines:
            s = to_e2_str(ln).replace("\t", "    ")
            if not s:
                wrapped.append("")
                continue
            while len(s) > cols:
                cut = s.rfind(" ", 0, cols + 1)
                if cut < int(cols * 0.45):
                    cut = cols
                wrapped.append(s[:cut].rstrip())
                s = s[cut:].lstrip()
            if s or not wrapped:
                wrapped.append(s)
        return wrapped

    def _render_log(self):
        total = len(self._wrapped_lines)
        vis = self.visible_lines
        max_off = max(0, total - vis)
        if self.auto_follow:
            self.scroll_offset = max_off
        else:
            if self.scroll_offset > max_off:
                self.scroll_offset = max_off
            if self.scroll_offset < 0:
                self.scroll_offset = 0
        view = self._wrapped_lines[self.scroll_offset : self.scroll_offset + vis]
        try:
            self["text"].setText("\n".join(view))
            if total > 0:
                end_n = min(total, self.scroll_offset + len(view))
                self["hint"].setText("Lines %d-%d / %d  |  UP/DOWN: Scroll" % (self.scroll_offset + 1, end_n, total))
        except Exception:
            pass

    def startOrAttach(self):
        if not self.attach_only and self.raw_cmd is not None:
            EXEC_JOB_MGR.start(self.job_title, self.raw_cmd, self.job_callback, session=self.session, allow_restart=self.allow_restart)
        else:
            self["title"].setText(EXEC_JOB_MGR.title or self.job_title)
        self.onJobOutput()
        if EXEC_JOB_MGR.finished:
            self.onJobFinished(EXEC_JOB_MGR.retval)
        elif self.pollTimer is not None:
            try:
                self.pollTimer.start(250, False)
            except Exception:
                pass

    def onJobOutput(self):
        try:
            self._last_ver = EXEC_JOB_MGR.version
            self._wrapped_lines = self._wrap_raw_lines(EXEC_JOB_MGR.get_lines())
            self._render_log()
        except Exception:
            pass

    def onJobFinished(self, retval=0):
        self._done_shown = True
        try:
            if self.pollTimer is not None:
                self.pollTimer.stop()
        except Exception:
            pass
        try:
            code = int(retval or 0)
            if code == 0:
                self["badge"].setText("[ OK ]  COMPLETE")
                self["ok_banner"].setText("[ OK ]   Completed Successfully!  —  Press OK / RED to Back or YELLOW for TV")
            else:
                self["badge"].setText("FINISHED [CODE %d]" % code)
                self["ok_banner"].setText("[ ! ]   Finished with Exit Code %d  —  Press OK / RED to Close" % code)
            self["key_red"].setText("OK / RED: Back to Store")
            self["key_yellow"].setText("YELLOW: Close Panel (Watch TV)")
        except Exception:
            pass

    def onScrollUp(self):
        self.auto_follow = False
        self.scroll_offset = max(0, self.scroll_offset - 5)
        self._render_log()

    def onScrollDown(self):
        max_off = max(0, len(self._wrapped_lines) - self.visible_lines)
        self.scroll_offset = min(max_off, self.scroll_offset + 5)
        if self.scroll_offset >= max_off:
            self.auto_follow = True
        self._render_log()

    def onPageUp(self):
        self.auto_follow = False
        self.scroll_offset = max(0, self.scroll_offset - self.visible_lines)
        self._render_log()

    def onPageDown(self):
        max_off = max(0, len(self._wrapped_lines) - self.visible_lines)
        self.scroll_offset = min(max_off, self.scroll_offset + self.visible_lines)
        if self.scroll_offset >= max_off:
            self.auto_follow = True
        self._render_log()

    def onOkPressed(self):
        if EXEC_JOB_MGR.finished:
            self.closeToStore()

    def onExitPressed(self):
        if EXEC_JOB_MGR.running:
            self.hideToWatchTV()
        else:
            self.closeToStore()

    def hideToWatchTV(self):
        if EXEC_JOB_MGR.running:
            EXEC_JOB_MGR.hidden_to_tv = True
        self._detachViewer()
        self.close("hide_tv")

    def closeToStore(self):
        EXEC_JOB_MGR.hidden_to_tv = False
        self._detachViewer()
        self.close("back_store")


class Mizou1984StoreScreen(Screen):
    def __init__(self, session):
        prefs = load_panel_settings()
        self.lang = prefs["lang"]
        self.theme_id = prefs["theme"]
        self.layout_id = prefs["layout"]
        self.is_grid_mode = (self.layout_id == "fhd_grid_tv")
        self.skin = build_skin(self.theme_id, self.layout_id, DESKTOP_WIDTH)

        Screen.__init__(self, session)
        self.session = session
        self.mode = "categories"
        self.current_hub = None
        self.current_category = "all"
        self.current_family = None
        self.current_family_title = ""
        self.current_uninstall_filter = "all"
        self.pending_remove_item = None
        self.doctor_items = []
        self.pending_repair_item = None
        self.crash_items = []
        self.pending_crash_diag = None
        self.cleaner_items = []
        self.pending_cleaner_items = []
        self.pending_install_plugin = None
        self.pending_update_ver = ""
        self.current_image_id = None
        self.current_image_title = ""
        self.current_image_brand = None
        self.current_image_box = None
        self.image_has_brands = False
        self.pending_image_build = None
        self._entries = []
        self._grid_index = 0
        self.batch_selected = {}
        self.batch_order = []
        self.detected_box, self.detected_brand = detect_box_info()
        self.catalog = list(PLUGIN_CATALOG)
        self._cat_plugins = {}
        self._cat_counts = {}
        self._bg_sync_result = None
        self._bg_ver_result = None
        self._bg_ver_inflight = set()
        self._is_closed = False
        self._pending_needs_gui_restart = False
        self._pending_reload_name = ""
        self._last_install_rc = 0
        self.remote_changelog = []
        self.is_cloud_synced = False
        _load_live_ver_disk_cache()
        load_compat_matrix()
        ensure_grid_icons()
        refresh_internet_status_async(force=True)
        self.rebuildCatalogIndex()

        self["header"] = Label("mizou1984 E2 Store")
        self["brand"] = Label("%s  |  v%s" % (BRAND_MARK, PLUGIN_VERSION))
        self["sysinfo"] = Label("")
        self["list_title"] = Label("")
        self["list"] = MenuList([])
        if self.is_grid_mode:
            self["minitv_title"] = Label("LIVE TV PREVIEW  |  MINI-TV")
            self["grid_page"] = Label("")
            for _gi in range(9):
                self["grid_sel_%d" % _gi] = Label("")
                self["grid_icon_%d" % _gi] = Pixmap()
                self["grid_chk_%d" % _gi] = Label("")
                self["grid_title_%d" % _gi] = Label("")
                self["grid_sub_%d" % _gi] = Label("")

        self["detail_kicker"] = Label("")
        self["detail_title"] = Label("mizou1984 E2 Store")
        self["detail_meta"] = Label("")
        self["detail_desc"] = Label("")
        self["detail_status"] = Label("")
        self["detail_hint"] = Label("")

        self["key_red"] = Label("")
        self["key_green"] = Label("")
        self["key_yellow"] = Label("")
        self["key_blue"] = Label("")
        self["key_menu"] = Label("")

        try:
            self["list"].onSelectionChanged.append(self.updateInspector)
        except Exception:
            pass

        self.verTimer = eTimer()
        try:
            self.verTimer.callback.append(self.refreshSelectedPluginLiveVersion)
        except AttributeError:
            self.verTimer_conn = self.verTimer.timeout.connect(self.refreshSelectedPluginLiveVersion)

        self.verApplyTimer = eTimer()
        try:
            self.verApplyTimer.callback.append(self.applyBgLiveVersion)
        except AttributeError:
            self.verApplyTimer_conn = self.verApplyTimer.timeout.connect(self.applyBgLiveVersion)

        self.bgSyncApplyTimer = eTimer()
        try:
            self.bgSyncApplyTimer.callback.append(self.applyBgCloudSync)
        except AttributeError:
            self.bgSyncApplyTimer_conn = self.bgSyncApplyTimer.timeout.connect(self.applyBgCloudSync)

        self.netTimer = eTimer()
        try:
            self.netTimer.callback.append(self.onTelemetryTick)
        except AttributeError:
            self.netTimer_conn = self.netTimer.timeout.connect(self.onTelemetryTick)

        self["actions"] = ActionMap(
            [
                "OkCancelActions",
                "ColorActions",
                "WizardActions",
                "NavigationActions",
                "ListboxActions",
                "DirectionActions",
                "ChannelSelectBaseActions",
                "NumberActions",
                "EPGSelectActions",
                "MenuActions",
            ],
            {
                "ok": self.onOk,
                "cancel": self.onBack,
                "back": self.onBack,
                "red": self.onBack,
                "green": self.onGreen,
                "yellow": self.onAutoUpdateAll,
                "blue": self.onCheckStoreUpdate,
                "menu": self.onOpenMenu,
                "0": self.onToggleBatchSelect,
                "info": self.onToggleBatchSelect,
                "up": self.onMoveUp,
                "upRepeated": self.onMoveUp,
                "moveUp": self.onMoveUp,
                "down": self.onMoveDown,
                "downRepeated": self.onMoveDown,
                "moveDown": self.onMoveDown,
                "left": self.onMoveLeft,
                "leftRepeated": self.onMoveLeft,
                "right": self.onMoveRight,
                "rightRepeated": self.onMoveRight,
                "pageUp": self.onPageUp,
                "prevBouquet": self.onPageUp,
                "pageDown": self.onPageDown,
                "nextBouquet": self.onPageDown,
                "top": self.onMoveTop,
                "moveTop": self.onMoveTop,
                "bottom": self.onMoveEnd,
                "moveEnd": self.onMoveEnd,
            },
            -2,
        )

        self.syncTimer = eTimer()
        try:
            self.syncTimer.callback.append(self.silentBackgroundCheck)
        except AttributeError:
            self.syncTimer_conn = self.syncTimer.timeout.connect(self.silentBackgroundCheck)

        self.applyStaticLabels()
        self.refreshHeaderInfo()
        self.loadCategories()
        try:
            self.netTimer.start(1800, False)
        except Exception:
            pass
        if UPDATE_FEED_BASE:
            self.onLayoutFinish.append(self.startSilentCheck)

    def _stopAllTimers(self):
        self._is_closed = True
        for tname in ("verTimer", "verApplyTimer", "syncTimer", "bgSyncApplyTimer", "netTimer"):
            tm = getattr(self, tname, None)
            if tm is not None:
                try:
                    tm.stop()
                except Exception:
                    pass

    def close(self, *args):
        self._stopAllTimers()
        return Screen.close(self, *args)

    def onTelemetryTick(self):
        if self._is_closed:
            return
        refresh_internet_status_async(force=False)
        self.refreshHeaderInfo(force_stats=False)
        if _NET_STATUS_CACHE.get("state") in ("Online", "Offline"):
            try:
                self.netTimer.stop()
                self.netTimer.start(25000, False)
            except Exception:
                pass

    def rebuildCatalogIndex(self):
        grouped = {}
        all_sorted = sorted(
            list(self.catalog),
            key=lambda p: to_e2_str(p.get("name", p.get("id", ""))).lower(),
        )
        grouped["all"] = all_sorted
        for p in all_sorted:
            cid = p.get("category", "")
            if cid:
                grouped.setdefault(cid, []).append(p)
        self._cat_plugins = grouped
        self._cat_counts = dict([(k, len(v)) for k, v in grouped.items()])

    def t(self, key):
        return tr_text(self.lang, key)

    def applyStaticLabels(self):
        if self.mode == "doctor_list":
            self["key_yellow"].setText(self.t("doctor_repair_all"))
            self["detail_hint"].setText(self.t("doctor_hint"))
        elif self.mode == "crash_doctor":
            self["key_yellow"].setText(self.t("crash_ai_btn"))
            self["detail_hint"].setText(self.t("crash_hint"))
        elif self.mode == "orphan_cleaner":
            self["key_yellow"].setText(self.t("cleaner_all_btn"))
            self["detail_hint"].setText(self.t("cleaner_hint"))
        elif self.mode == "uninstall_list":
            self["key_yellow"].setText(self.t("auto_update"))
            self["detail_hint"].setText(self.t("hint_batch") % len(self.batch_order))
        elif self.mode == "uninstall_menu":
            self["key_yellow"].setText(self.t("auto_update"))
            self["detail_hint"].setText(self.t("hint_uninstall"))
        elif self.mode == "plugins":
            self["key_yellow"].setText(self.t("auto_update"))
            self["detail_hint"].setText(self.t("hint_batch") % len(self.batch_order))
        else:
            self["key_yellow"].setText(self.t("auto_update"))
            self["detail_hint"].setText(self.t("hint_main"))
        self["key_blue"].setText(self.t("update_store"))
        self["key_menu"].setText(self.t("menu_btn"))
        self._update_batch_green_btn()

    def startSilentCheck(self):
        self.syncTimer.start(700, True)

    def _bgCloudSyncWorker(self):
        res = {"plugins": None, "changelog": None, "remote_ver": None}
        try:
            raw_cat = fetch_remote_text(UPDATE_FEED_BASE + "/catalog.json", timeout=4)
            if raw_cat:
                parsed = json.loads(raw_cat)
                if isinstance(parsed.get("changelog"), list):
                    res["changelog"] = parsed.get("changelog")
                plugins = parsed.get("plugins")
                if isinstance(plugins, list) and len(plugins) > 0:
                    res["plugins"] = plugins
        except Exception:
            pass
        try:
            remote_ver = fetch_remote_text(UPDATE_FEED_BASE + "/version.txt", timeout=4)
            if is_valid_version(remote_ver):
                res["remote_ver"] = remote_ver.strip()
        except Exception:
            pass
        try:
            raw_compat = fetch_remote_text(UPDATE_FEED_BASE + "/compatibility.json", timeout=4)
            if raw_compat:
                save_compat_matrix_raw(raw_compat)
        except Exception:
            pass
        self._bg_sync_result = res

    def silentBackgroundCheck(self):
        if not UPDATE_FEED_BASE or self._is_closed:
            return
        self._bg_sync_result = None
        try:
            th = threading.Thread(target=self._bgCloudSyncWorker)
            th.daemon = True
            th.start()
            self.bgSyncApplyTimer.start(250, False)
        except Exception:
            pass

    def applyBgCloudSync(self):
        if self._is_closed:
            try:
                self.bgSyncApplyTimer.stop()
            except Exception:
                pass
            return
        res = self._bg_sync_result
        if res is None:
            return
        try:
            self.bgSyncApplyTimer.stop()
        except Exception:
            pass
        self._bg_sync_result = None
        if res.get("changelog") is not None:
            self.remote_changelog = res["changelog"]
        if res.get("plugins"):
            self.catalog = res["plugins"]
            self.rebuildCatalogIndex()
            self.is_cloud_synced = True
            self.refreshHeaderInfo()
            if self.mode == "categories":
                prev_idx = self._get_selected_idx()
                self.loadCategories()
                if prev_idx > 0 and prev_idx < len(self._entries):
                    self._set_selected_idx(prev_idx)
        remote_ver = res.get("remote_ver")
        if remote_ver and remote_ver != PLUGIN_VERSION:
            self.pending_update_ver = remote_ver
            self.session.openWithCallback(
                self.confirmStoreUpdate,
                MessageBox,
                format_update_message(self.lang, self.pending_update_ver, self.remote_changelog),
                MessageBox.TYPE_YESNO,
            )

    def onCheckStoreUpdate(self):
        if not UPDATE_FEED_BASE:
            self.onSystemUpgrade()
            return
        remote_ver = fetch_remote_text(UPDATE_FEED_BASE + "/version.txt", timeout=5)
        if not is_valid_version(remote_ver):
            self.session.open(
                MessageBox,
                self.t("unreachable"),
                MessageBox.TYPE_WARNING,
            )
        elif remote_ver.strip() == PLUGIN_VERSION:
            self.session.open(
                MessageBox,
                self.t("up_to_date") % PLUGIN_VERSION,
                MessageBox.TYPE_INFO,
            )
        else:
            self.pending_update_ver = remote_ver.strip()
            notes = list(self.remote_changelog)
            raw_cat = fetch_remote_text(UPDATE_FEED_BASE + "/catalog.json", timeout=4)
            if raw_cat:
                try:
                    parsed = json.loads(raw_cat)
                    if isinstance(parsed.get("changelog"), list):
                        notes = parsed.get("changelog")
                        self.remote_changelog = notes
                except Exception:
                    pass
            self.session.openWithCallback(
                self.confirmStoreUpdate,
                MessageBox,
                format_update_message(self.lang, self.pending_update_ver, notes),
                MessageBox.TYPE_YESNO,
            )

    def confirmStoreUpdate(self, answer):
        if answer and UPDATE_FEED_BASE:
            ts = int(time.time())
            raw_url = "%s/installer.sh?t=%d" % (UPDATE_FEED_BASE, ts)
            py_url = "%s/plugin.py?t=%d" % (UPDATE_FEED_BASE, ts)
            exp_ver = to_e2_str(getattr(self, "pending_update_ver", "") or "")
            cmd = (
                'rm -f /tmp/mizou1984_update.sh /tmp/mizou1984_update.clean /tmp/mizou1984_plugin_new.py; '
                'echo "============================================================"; '
                'echo "[mizou1984] Downloading Store Update (Expected: v%s)..."; '
                'echo "============================================================"; '
                '(curl -fsSLk -H "Cache-Control: no-cache" -o /tmp/mizou1984_update.sh "%s" 2>/dev/null '
                '|| wget --no-check-certificate -q -O /tmp/mizou1984_update.sh "%s"); '
                'if [ -s /tmp/mizou1984_update.sh ]; then '
                r'tr -d "\015" < /tmp/mizou1984_update.sh > /tmp/mizou1984_update.clean && mv -f /tmp/mizou1984_update.clean /tmp/mizou1984_update.sh; '
                """DL_VER=$(awk -F'"' '/^PLUGIN_VERSION = /{print $2; exit}' /tmp/mizou1984_update.sh 2>/dev/null); """
                'echo "[mizou1984] Downloaded installer.sh version: v$DL_VER"; '
                'if grep -q "EOF_MIZOU1984_UPDATER" /tmp/mizou1984_update.sh 2>/dev/null && [ -n "$DL_VER" ] && [ "$DL_VER" != "%s" ]; then '
                'chmod +x /tmp/mizou1984_update.sh && /bin/sh /tmp/mizou1984_update.sh; '
                'else '
                'echo "[mizou1984] installer.sh on server is still v$DL_VER (expected v%s) or incomplete — checking direct plugin.py..."; '
                '(curl -fsSLk -H "Cache-Control: no-cache" -o /tmp/mizou1984_plugin_new.py "%s" 2>/dev/null '
                '|| wget --no-check-certificate -q -O /tmp/mizou1984_plugin_new.py "%s"); '
                'if [ -s /tmp/mizou1984_plugin_new.py ] && grep -q "Mizou1984StoreScreen" /tmp/mizou1984_plugin_new.py 2>/dev/null; then '
                r'tr -d "\015" < /tmp/mizou1984_plugin_new.py > "%s/plugin.py"; '
                'rm -rf "%s/__pycache__" "%s"/*.pyc "%s"/*.pyo; '
                '(python3 -m py_compile "%s/plugin.py" 2>/dev/null || python -m py_compile "%s/plugin.py" 2>/dev/null || true); '
                '[ -n "%s" ] && echo "%s" > "%s/store_version.txt"; '
                'echo "[mizou1984] Updated plugin.py directly! Restarting Enigma2 GUI..."; '
                'sync; sleep 1; '
                '(wget -qO- "http://127.0.0.1/web/powerstate?newstate=3" >/dev/null 2>&1 || true); '
                '(sleep 2; if [ -f /var/lib/dpkg/status ]; then systemctl restart enigma2; else killall -9 enigma2; fi) >/dev/null 2>&1 & '
                'else '
                'echo "[mizou1984] ERROR: installer.sh on GitHub is still v$DL_VER! Please upload the new v%s installer.sh to your repo."; '
                'fi; fi; '
                'else echo "[mizou1984] Update download failed — check internet connection."; fi'
            ) % (
                exp_ver,
                raw_url,
                raw_url,
                PLUGIN_VERSION,
                exp_ver,
                py_url,
                py_url,
                PLUGIN_DIR,
                PLUGIN_DIR,
                PLUGIN_DIR,
                PLUGIN_DIR,
                PLUGIN_DIR,
                PLUGIN_DIR,
                exp_ver,
                exp_ver,
                STATE_DIR,
                exp_ver,
            )
            self.runConsoleCmd(
                "Updating mizou1984 Exclusive E2 Store -> v%s..." % (exp_ver or "Latest"),
                cmd,
                allow_restart=True,
            )

    def refreshHeaderInfo(self, force_stats=False):
        if getattr(self, "_is_closed", False):
            return
        py_ver = "%d.%d" % (sys.version_info[0], sys.version_info[1])
        img_name = detect_installed_image_name()
        net_state = get_internet_status_label()
        ip_addr = get_cached_lan_ip()
        sync_label = self.t("cloud_synced") if self.is_cloud_synced else self.t("direct_sources")
        theme_name = PANEL_THEMES.get(self.theme_id, PANEL_THEMES["midnight_cyan"])["name"]
        free_mb = get_free_flash_mb("/", force=force_stats)
        ram_mb = get_free_ram_mb(force=force_stats)
        parts = [img_name, "Py %s" % py_ver, "Net: %s" % net_state, "IP: %s" % ip_addr]
        if free_mb is not None:
            parts.append((self.t("flash_low_lbl") if free_mb < 25.0 else self.t("flash_free_lbl")) % free_mb)
        if ram_mb is not None:
            parts.append(self.t("ram_free_lbl") % ram_mb)
        self["sysinfo"].setText("  |  ".join(parts))
        bg_note = "  [BG RUNNING]" if EXEC_JOB_MGR.running else ""
        self["detail_status"].setText(
            (self.t("status_line") % (BRAND_MARK, PLUGIN_VERSION, AUTO_SCHEDULE, theme_name, get_lang_name(self.lang)))
            + ("\n%s%s" % (sync_label, bg_note))
        )

    def _clear_batch(self):
        self.batch_selected = {}
        self.batch_order = []

    def _item_batch_key(self, data):
        if not isinstance(data, dict):
            return None
        if self.mode == "plugins":
            if data.get("_is_family"):
                return None
            pid = data.get("id", "")
            if pid in LIVE_IMAGE_IDS or pid in INTERACTIVE_BACKUP_IDS or pid in INTERACTIVE_AUTO_PICON_IDS:
                return None
            return pid
        if self.mode == "uninstall_list":
            return to_e2_str(data.get("target") or data.get("name") or "")
        return None

    def _update_batch_green_btn(self):
        cnt = len(self.batch_order)
        if self.mode == "plugins":
            if cnt > 0:
                self["key_green"].setText(self.t("batch_install") % cnt)
            else:
                sel = self._get_selected_pair()
                if sel and isinstance(sel[1], dict) and sel[1].get("_is_family"):
                    self["key_green"].setText(self.t("open_cat"))
                else:
                    self["key_green"].setText(self.t("install"))
            self["detail_hint"].setText(self.t("hint_batch") % cnt)
        elif self.mode == "uninstall_list":
            self["key_green"].setText((self.t("batch_remove") % cnt) if cnt > 0 else self.t("remove"))
            self["detail_hint"].setText(self.t("hint_batch") % cnt)

    def _format_plugin_row(self, p):
        if p.get("_is_family"):
            fname = to_e2_str(p.get("name", ""))
            cnt = int(p.get("count", len(p.get("items", []))))
            sel_cnt = sum([1 for x in p.get("items", []) if x.get("id") in self.batch_selected])
            sel_tag = " [v:%d]" % sel_cnt if sel_cnt > 0 else ""
            return "    [+] %s  (%s)%s" % (fname, self.t("family_editions") % cnt, sel_tag)
        pid = p.get("id", "")
        dev = to_e2_str(p.get("developer", ""))
        live_tag = self.t("ver_live_tag")
        with _LIVE_VER_LOCK:
            cached_v = _LIVE_VER_CACHE.get(pid)
        ver = to_e2_str(cached_v if cached_v else p.get("version", ""))
        pname = to_e2_str(p.get("name", pid))
        c_badge, _c_state, _cw, _cb = get_plugin_compat_info(p)
        prefix = "[v] " if pid in self.batch_selected else "    "
        if dev:
            if cached_v:
                return "%s%s  v%s [%s | %s]  (%s)" % (prefix, pname, ver, live_tag, c_badge, dev)
            return "%s%s  v%s [%s]  (%s)" % (prefix, pname, ver, c_badge, dev)
        return "%s%s [%s]" % (prefix, pname, c_badge)

    def _format_uninstall_row(self, item):
        key = self._item_batch_key(item)
        prefix = "[v] " if (key and key in self.batch_selected) else "    "
        return "%s%s  %s  (%s)" % (prefix, item["tag"], item["name"], item["version"])

    def _set_entries(self, entries, reset_idx=True):
        self._entries = list(entries)
        if reset_idx:
            self._grid_index = 0
        elif self._grid_index >= len(self._entries):
            self._grid_index = max(0, len(self._entries) - 1)
        self["list"].setList(self._entries)
        if not reset_idx and self._entries:
            try:
                self["list"].moveToIndex(self._grid_index)
            except Exception:
                pass
        self._render_grid_page()

    def _get_selected_idx(self):
        if self.is_grid_mode:
            return self._grid_index
        try:
            return self["list"].getSelectedIndex()
        except Exception:
            return self._grid_index

    def _set_selected_idx(self, idx):
        count = len(self._entries)
        if count <= 0:
            self._grid_index = 0
            return
        idx = max(0, min(count - 1, int(idx)))
        self._grid_index = idx
        try:
            self["list"].moveToIndex(idx)
        except Exception:
            pass
        if self.is_grid_mode:
            self._render_grid_page()
        self.updateInspector()

    def _get_selected_pair(self):
        if self.is_grid_mode:
            if 0 <= self._grid_index < len(self._entries):
                return self._entries[self._grid_index]
            return None
        try:
            cur = self["list"].getCurrent()
            if cur:
                return cur
        except Exception:
            pass
        if 0 <= self._grid_index < len(self._entries):
            return self._entries[self._grid_index]
        return None

    def _grid_tile_text(self, label, payload):
        raw = to_e2_str(label).strip()
        if raw.startswith("[v] "):
            raw = raw[4:].strip()
        if self.mode == "plugins" and isinstance(payload, dict):
            if payload.get("_is_family"):
                title = to_e2_str(payload.get("name", raw))
                cnt = int(payload.get("count", 0))
                dev = to_e2_str(payload.get("developer", ""))
                sel_cnt = sum([1 for x in payload.get("items", []) if x.get("id") in self.batch_selected])
                chk = "[v:%d] %d" % (sel_cnt, cnt) if sel_cnt > 0 else "[+%d]" % cnt
                sub = ("%s  |  %s" % (self.t("family_editions") % cnt, dev)) if dev else (self.t("family_editions") % cnt)
                return (title[:38], sub[:34], chk)
            title = to_e2_str(payload.get("name", raw))
            ver = to_e2_str(payload.get("version", ""))
            dev = to_e2_str(payload.get("developer", ""))
            badge, _st, _w, _b = get_plugin_compat_info(payload)
            bkey = self._item_batch_key(payload)
            chk = "[v] %s" % badge if (bkey and bkey in self.batch_selected) else badge
            sub = "v%s  |  %s" % (ver, dev) if dev else ("v%s" % ver if ver else badge)
            return (title[:38], sub[:34], chk)
        if self.mode == "uninstall_list" and isinstance(payload, dict):
            title = to_e2_str(payload.get("name", raw))
            bkey = self._item_batch_key(payload)
            chk = "[v] DEL" if (bkey and bkey in self.batch_selected) else to_e2_str(payload.get("tag", ""))
            sub = "%s | %s" % (to_e2_str(payload.get("kind", "")), to_e2_str(payload.get("version", "")))
            return (title[:38], sub[:34], chk)
        m_cnt = re.search(r"\[([0-9]+)\]$", raw)
        chk = ("[%s]" % m_cnt.group(1)) if m_cnt else ""
        title_clean = re.sub(r"\s*\[[0-9]+\]$", "", raw).strip()
        sub = ""
        if "  (" in title_clean:
            pts = title_clean.split("  (", 1)
            title_clean = pts[0].strip()
            sub = "(" + pts[1].strip()
        elif " — " in title_clean:
            pts = title_clean.split(" — ", 1)
            title_clean = pts[0].strip()
            sub = pts[1].strip()
        elif self.mode == "categories":
            sub = "Open Section"
        return (title_clean[:40], sub[:34], chk)

    def _render_grid_page(self):
        if not self.is_grid_mode:
            return
        total = len(self._entries)
        per_page = 9
        pages = max(1, (total + per_page - 1) // per_page)
        cur_idx = max(0, min(max(0, total - 1), self._grid_index))
        self._grid_index = cur_idx
        page = cur_idx // per_page
        start = page * per_page
        try:
            self["grid_page"].setText("Page %d / %d  (%d)" % (page + 1, pages, total))
        except Exception:
            pass
        for slot in range(per_page):
            e_idx = start + slot
            sel_w = self["grid_sel_%d" % slot]
            icon_w = self["grid_icon_%d" % slot]
            chk_w = self["grid_chk_%d" % slot]
            ttl_w = self["grid_title_%d" % slot]
            sub_w = self["grid_sub_%d" % slot]
            if e_idx < total:
                label, payload = self._entries[e_idx]
                t_txt, s_txt, c_txt = self._grid_tile_text(label, payload)
                is_active = (e_idx == cur_idx)
                try:
                    if is_active:
                        sel_w.show()
                    else:
                        sel_w.hide()
                except Exception:
                    pass
                try:
                    ttl_w.setText(("> " + t_txt) if is_active else t_txt)
                    sub_w.setText(s_txt)
                    chk_w.setText(c_txt)
                    ttl_w.show()
                    sub_w.show()
                    chk_w.show()
                    icon_w.show()
                except Exception:
                    pass
                icon_key = payload if isinstance(payload, str) else (payload.get("category", "all") if isinstance(payload, dict) else "all")
                ipng = get_grid_icon_path(icon_key, self.mode, payload)
                try:
                    if getattr(icon_w, "instance", None) is not None and ipng and os.path.exists(ipng):
                        icon_w.instance.setPixmapFromFile(ipng)
                except Exception:
                    pass
            else:
                try:
                    sel_w.hide()
                    ttl_w.setText("")
                    sub_w.setText("")
                    chk_w.setText("")
                    icon_w.hide()
                except Exception:
                    pass

    def onConsoleClosed(self, result=None):
        needs_gui = getattr(self, "_pending_needs_gui_restart", False)
        last_rc = getattr(self, "_last_install_rc", 1)
        pname = getattr(self, "_pending_reload_name", "")
        self._pending_needs_gui_restart = False
        self._pending_reload_name = ""
        if result == "hide_tv":
            self.close()
            return
        if needs_gui and last_rc == 0:
            msg = self.t("post_install_gui_ask") % (pname or "Plugin")
            self.session.openWithCallback(
                self.confirmRestartGui,
                MessageBox,
                msg,
                MessageBox.TYPE_YESNO,
            )

    def runConsoleCmd(self, title, cmd, callback=None, allow_restart=False):
        self.session.openWithCallback(self.onConsoleClosed, Mizou1984Console, title=title, raw_cmd=cmd, theme_id=self.theme_id, job_callback=callback, allow_restart=allow_restart)

    def onToggleBatchSelect(self):
        if self.mode not in ("plugins", "uninstall_list"):
            return
        cur = self._get_selected_pair()
        if not cur or not isinstance(cur[1], dict):
            return
        key = self._item_batch_key(cur[1])
        if not key:
            msg = self.t("family_batch_msg") if cur[1].get("_is_family") else "This interactive item must be opened individually with OK."
            self.session.open(MessageBox, msg, MessageBox.TYPE_INFO, timeout=3)
            return
        if key in self.batch_selected:
            del self.batch_selected[key]
            self.batch_order = [k for k in self.batch_order if k != key]
        else:
            self.batch_selected[key] = cur[1]
            self.batch_order.append(key)
        idx = self._get_selected_idx()
        if 0 <= idx < len(self._entries):
            new_lbl = self._format_plugin_row(cur[1]) if self.mode == "plugins" else self._format_uninstall_row(cur[1])
            self._entries[idx] = (new_lbl, cur[1])
            self._set_entries(self._entries, reset_idx=False)
        self._update_batch_green_btn()
        self.updateInspector()

    def onBatchSelectAll(self):
        if self.mode not in ("plugins", "uninstall_list"):
            return
        updated = []
        for _lbl, data in self._entries:
            k = self._item_batch_key(data)
            if k:
                if k not in self.batch_selected:
                    self.batch_order.append(k)
                self.batch_selected[k] = data
            nlbl = self._format_plugin_row(data) if (self.mode == "plugins" and isinstance(data, dict)) else (self._format_uninstall_row(data) if (self.mode == "uninstall_list" and isinstance(data, dict)) else _lbl)
            updated.append((nlbl, data))
        self._set_entries(updated, reset_idx=False)
        self._update_batch_green_btn()

    def onBatchClearAll(self):
        if self.mode not in ("plugins", "uninstall_list"):
            return
        self._clear_batch()
        updated = []
        for _lbl, data in self._entries:
            nlbl = self._format_plugin_row(data) if (self.mode == "plugins" and isinstance(data, dict)) else (self._format_uninstall_row(data) if (self.mode == "uninstall_list" and isinstance(data, dict)) else _lbl)
            updated.append((nlbl, data))
        self._set_entries(updated, reset_idx=False)
        self._update_batch_green_btn()

    def onMoveLeft(self):
        if self.is_grid_mode:
            if self._grid_index > 0:
                self._set_selected_idx(self._grid_index - 1)
            return
        self.onPageUp()

    def onMoveRight(self):
        if self.is_grid_mode:
            if self._grid_index + 1 < len(self._entries):
                self._set_selected_idx(self._grid_index + 1)
            return
        self.onPageDown()

    def onMoveUp(self):
        if self.is_grid_mode:
            if len(self._entries) > 0:
                self._set_selected_idx(max(0, self._grid_index - 3))
            return
        if self["list"].instance is not None:
            try:
                self["list"].up()
            except Exception:
                self["list"].instance.moveSelection(self["list"].instance.moveUp)
        self.updateInspector()

    def onMoveDown(self):
        if self.is_grid_mode:
            if len(self._entries) > 0:
                self._set_selected_idx(min(len(self._entries) - 1, self._grid_index + 3))
            return
        if self["list"].instance is not None:
            try:
                self["list"].down()
            except Exception:
                self["list"].instance.moveSelection(self["list"].instance.moveDown)
        self.updateInspector()

    def onPageUp(self):
        if self.is_grid_mode:
            if len(self._entries) > 0:
                self._set_selected_idx(max(0, self._grid_index - 9))
            return
        if self["list"].instance is not None:
            try:
                self["list"].pageUp()
            except Exception:
                self["list"].instance.moveSelection(self["list"].instance.pageUp)
        self.updateInspector()

    def onPageDown(self):
        if self.is_grid_mode:
            if len(self._entries) > 0:
                self._set_selected_idx(min(len(self._entries) - 1, self._grid_index + 9))
            return
        if self["list"].instance is not None:
            try:
                self["list"].pageDown()
            except Exception:
                self["list"].instance.moveSelection(self["list"].instance.pageDown)
        self.updateInspector()

    def onMoveTop(self):
        self._set_selected_idx(0)

    def onMoveEnd(self):
        count = len(self._entries)
        if count > 0:
            self._set_selected_idx(count - 1)

    def updateInspector(self):
        sel = self._get_selected_pair()
        if not sel:
            return
        if self.mode == "categories":
            cat_id = sel[1]
            if cat_id == "__crash_doctor__":
                self["detail_kicker"].setText(self.t("crash_kicker"))
                self["detail_title"].setText(self.t("hub_crash"))
                self["detail_meta"].setText("Auto-Scan: /home/root/logs · /media/hdd · /tmp\nFixes: Disable Plugin | Reset Skin | Install Lib")
                self["detail_desc"].setText(self.t("hub_crash_desc"))
                return
            if cat_id == "__orphan_cleaner__":
                self["detail_kicker"].setText(self.t("cleaner_kicker"))
                self["detail_title"].setText(self.t("hub_cleaner"))
                self["detail_meta"].setText("Targets: Unused Locales (Keep AR/EN/FR) | Orphan Picons\nOld XtraEvent Posters | Deleted Plugin Configs")
                self["detail_desc"].setText(self.t("hub_cleaner_desc"))
                return
            if cat_id == "__system_care__":
                self["detail_kicker"].setText("SYSTEM CARE  |  MAINTENANCE SUITE")
                self["detail_title"].setText(self.t("hub_care"))
                self["detail_meta"].setText("Tools: QR Web Remote (8899) | Lcd4linux LCD | Plugin Doctor\nUninstall Manager | RAM Booster | Quick Filter")
                self["detail_desc"].setText(self.t("hub_care_desc"))
                return
            if cat_id == "__web_remote__":
                self["detail_kicker"].setText("E2STORE WEB REMOTE (PORT 8899)  |  QR CODE")
                self["detail_title"].setText(self.t("hub_web_lcd"))
                self["detail_meta"].setText("URL: %s\nIncludes: Phone IPTV/OSCam Injector + Crash Logs + Lcd4linux" % WEB_REMOTE_MGR.get_url())
                self["detail_desc"].setText(self.t("hub_web_lcd_desc"))
                return
            hub_match = [h for h in PANEL_HUBS if h[0] == cat_id]
            if hub_match:
                h_id, h_key, h_desc_key, h_cats = hub_match[0]
                h_total = sum([self._cat_counts.get(cid, 0) for cid in h_cats])
                self["detail_kicker"].setText("EXECUTIVE DEPARTMENT  |  %d SECTIONS" % len(h_cats))
                self["detail_title"].setText(self.t(h_key))
                self["detail_meta"].setText(
                    "%s\n%s\n%s" % (self.t("plugins_avail") % h_total, self.t("source_mode"), self.t("compat"))
                )
                self["detail_desc"].setText(self.t(h_desc_key))
                return
            cat_meta = [c for c in CATEGORIES if c[0] == cat_id]
            title = self.t(cat_meta[0][1]) if cat_meta else cat_id
            desc = cat_meta[0][2] if cat_meta else ""
            count = self._cat_counts.get(cat_id, 0)
            self["detail_kicker"].setText(self.t("cat_overview"))
            self["detail_title"].setText(title)
            self["detail_meta"].setText(
                "%s\n%s\n%s"
                % (self.t("plugins_avail") % count, self.t("source_mode"), self.t("compat"))
            )
            self["detail_desc"].setText(desc)
        elif self.mode == "hub_categories":
            cat_id = sel[1]
            cat_meta = [c for c in CATEGORIES if c[0] == cat_id]
            title = self.t(cat_meta[0][1]) if cat_meta else cat_id
            desc = cat_meta[0][2] if cat_meta else ""
            count = self._cat_counts.get(cat_id, 0)
            self["detail_kicker"].setText(self.t("cat_overview"))
            self["detail_title"].setText(title)
            self["detail_meta"].setText(
                "%s\n%s\n%s"
                % (self.t("plugins_avail") % count, self.t("source_mode"), self.t("compat"))
            )
            self["detail_desc"].setText(desc)
        elif self.mode == "system_care":
            act = sel[1]
            if act == "web_remote":
                self["detail_kicker"].setText("E2STORE WEB REMOTE  |  TWISTED PORT 8899")
                self["detail_title"].setText(self.t("care_web_remote"))
                self["detail_meta"].setText("URL: %s\nScan QR on TV -> Browse, Install, Crash Logs & Paste IPTV/OSCam" % WEB_REMOTE_MGR.get_url())
                self["detail_desc"].setText(self.t("hub_web_lcd_desc"))
            elif act == "lcd4linux":
                self["detail_kicker"].setText("LCD4LINUX  |  COLOR FRONT-PANEL LCD")
                self["detail_title"].setText(self.t("care_lcd4linux"))
                self["detail_meta"].setText("Controls: Channel Picons | Digital Clock | Progress Bar | SNR | Standby Weather")
                self["detail_desc"].setText("Install Lcd4linux and apply 1-click pro color front-panel presets directly to /etc/enigma2/lcd4config (with .bak backup).")
            elif act == "doctor":
                self["detail_kicker"].setText(self.t("doctor_kicker"))
                self["detail_title"].setText(self.t("cat_doctor"))
                self["detail_meta"].setText("Checks: Syntax | Missing Modules | __init__.py | .pyc | opkg/dpkg")
                self["detail_desc"].setText(self.t("cat_doctor_desc"))
            elif act == "uninstall":
                self["detail_kicker"].setText(self.t("uninstall_kicker"))
                self["detail_title"].setText(self.t("cat_uninstall"))
                self["detail_meta"].setText("Scope: opkg / dpkg / Extensions / Skins / Softcam Binaries")
                self["detail_desc"].setText(self.t("cat_uninstall_desc"))
            elif act == "ram_boost":
                self["detail_kicker"].setText("MEMORY OPTIMIZER")
                self["detail_title"].setText(self.t("care_ram"))
                self["detail_meta"].setText("Action: sync + drop_caches (Safe live memory recovery)")
                self["detail_desc"].setText("Frees cached RAM safely without interrupting live TV playback or recordings.")
            else:
                self["detail_kicker"].setText("QUICK FILTER")
                self["detail_title"].setText(self.t("care_filter"))
                self["detail_meta"].setText("Instant jump across A-Z, IPTV, Skins, Softcams, MultiBoot & Sports")
                self["detail_desc"].setText("Filter all %d catalog items instantly by letter or specialty." % len(self.catalog))
        elif self.mode == "crash_doctor":
            diag = sel[1]
            self["detail_kicker"].setText(self.t("crash_kicker"))
            if not diag:
                self["detail_title"].setText("No Crash Logs Detected")
                self["detail_meta"].setText("Scanned: /home/root/logs · /media/hdd · /media/usb · /tmp")
                self["detail_desc"].setText(self.t("crash_none"))
                return
            self["detail_title"].setText("[%s] %s" % (diag.get("severity", "HIGH"), diag.get("culprit", "")))
            self["detail_meta"].setText(
                "File: %s (%s)\nError: %s\nFix: %s"
                % (diag.get("filename", ""), diag.get("mtime_str", ""), diag.get("tech_error", "")[:58], diag.get("fix_label", ""))
            )
            self["detail_desc"].setText(to_e2_str(diag.get("summary", "")))
        elif self.mode == "orphan_cleaner":
            item = sel[1]
            self["detail_kicker"].setText(self.t("cleaner_kicker"))
            if not item:
                self["detail_title"].setText("Flash Memory Clean")
                self["detail_meta"].setText("")
                self["detail_desc"].setText("No orphan leftovers detected.")
                return
            self["detail_title"].setText("%s  %s" % (item.get("tag", ""), item.get("title", "")))
            self["detail_meta"].setText(
                "Items Found: %d   |   Reclaimable: %.2f MB\nSample: %s"
                % (item.get("count", 0), item.get("mb", 0.0), to_e2_str(item.get("sample", ""))[:72])
            )
            self["detail_desc"].setText(to_e2_str(item.get("desc", "")))
        elif self.mode == "plugins":
            p = sel[1]
            self._update_batch_green_btn()
            if isinstance(p, dict) and p.get("_is_family"):
                cnt = int(p.get("count", len(p.get("items", []))))
                ftitle = to_e2_str(p.get("name", ""))
                self["detail_kicker"].setText(self.t("family_kicker"))
                self["detail_title"].setText("%s  (%s)" % (ftitle, self.t("family_editions") % cnt))
                self["detail_meta"].setText(
                    "%s\n%s\n%s"
                    % (
                        self.t("dev_label") % to_e2_str(p.get("developer", "Multiple")),
                        self.t("family_count_meta") % cnt,
                        self.t("family_open_hint"),
                    )
                )
                names_preview = "\n".join(["- %s (v%s)" % (to_e2_str(x.get("name", "")), to_e2_str(x.get("version", ""))) for x in p.get("items", [])[:5]])
                if cnt > 5:
                    names_preview += "\n+ %d more..." % (cnt - 5)
                self["detail_desc"].setText(names_preview)
                return
            dev = to_e2_str(p.get("developer", "Official Developer"))
            pid = p.get("id", "")
            with _LIVE_VER_LOCK:
                has_cached = pid in _LIVE_VER_CACHE
                cached_v = _LIVE_VER_CACHE.get(pid)
            ver = to_e2_str(cached_v if cached_v else p.get("version", "Latest"))
            ver_display = "%s [%s]" % (ver, self.t("ver_live_tag")) if cached_v else ver
            size = to_e2_str(p.get("size", "Auto"))
            desc = to_e2_str(p.get("description", "Official Enigma2 plugin updated automatically from its developer source."))
            c_badge, _c_state, c_works, c_broken = get_plugin_compat_info(p)
            votes_str = ("  (Works: %d | Broken: %d)" % (c_works, c_broken)) if (c_works + c_broken) > 0 else ""
            self["detail_kicker"].setText(self.t("plugin_details"))
            self["detail_title"].setText(to_e2_str(p.get("name", pid)))
            self["detail_meta"].setText(
                "%s\n%s\n%s%s"
                % (
                    self.t("dev_label") % dev,
                    self.t("ver_size") % (ver_display, size),
                    self.t("compat_label") % c_badge,
                    votes_str,
                )
            )
            self["detail_desc"].setText(desc)
            if not has_cached and pid not in LIVE_IMAGE_IDS and pid not in INTERACTIVE_BACKUP_IDS and pid not in INTERACTIVE_AUTO_PICON_IDS:
                try:
                    self.verTimer.stop()
                    self.verTimer.start(350, True)
                except Exception:
                    pass
        elif self.mode in ("image_brands", "image_boxes", "image_builds"):
            item = sel[1]
            my_box_lbl = self.detected_box if self.detected_box else "Auto"
            self["detail_kicker"].setText("OFFICIAL IMAGE BROWSER  |  LIVE MIRROR")
            if not item:
                self["detail_title"].setText(self.current_image_title or "No builds found")
                self["detail_meta"].setText("Detected Receiver: %s" % my_box_lbl)
                self["detail_desc"].setText("Press RED to go back and try another brand or receiver.")
                return
            if self.mode == "image_builds":
                self["detail_title"].setText(to_e2_str(item.get("filename", "")))
                self["detail_meta"].setText(
                    "Image: %s\nSize: %s\nReceiver: %s"
                    % (self.current_image_title, to_e2_str(item.get("size", "Official ZIP")), my_box_lbl)
                )
                self["detail_desc"].setText("Press OK / GREEN to choose save folder (/media/hdd/images or /media/usb/images) and download this official image directly.")
            else:
                self["detail_title"].setText(to_e2_str(item.get("label", "")))
                self["detail_meta"].setText(
                    "Image: %s\nYour Receiver: %s\nSource: Official Live Mirror"
                    % (self.current_image_title, my_box_lbl)
                )
                self["detail_desc"].setText("Press OK to browse all available latest official builds for this receiver and download directly to HDD / USB.")
        elif self.mode == "uninstall_menu":
            bucket_id = sel[1]
            self["detail_kicker"].setText(self.t("uninstall_kicker"))
            self["detail_title"].setText(sel[0].strip())
            self["detail_meta"].setText(
                "Filter: %s\nManager: %s" % (bucket_id.upper(), "dpkg (DreamOS)" if IS_DREAMOS else "opkg + Filesystem")
            )
            self["detail_desc"].setText(self.t("cat_uninstall_desc"))
        elif self.mode == "uninstall_list":
            item = sel[1]
            if not item:
                self["detail_kicker"].setText(self.t("uninstall_kicker"))
                self["detail_title"].setText(self.t("u_empty"))
                self["detail_meta"].setText("")
                self["detail_desc"].setText("")
                return
            kind = item.get("kind")
            if kind == "pkg":
                type_label = self.t("u_type_pkg") % ("dpkg" if IS_DREAMOS else "opkg")
            elif kind == "bin":
                type_label = self.t("u_type_bin")
            else:
                type_label = self.t("u_type_dir")
            self["detail_kicker"].setText(self.t("uninstall_kicker"))
            self["detail_title"].setText(to_e2_str(item.get("name", "")))
            self["detail_meta"].setText(
                "Type: %s\nVersion: %s\nTarget: %s"
                % (type_label, to_e2_str(item.get("version", "")), to_e2_str(item.get("target", "")))
            )
            self["detail_desc"].setText(self.t("hint_uninstall"))
        elif self.mode == "doctor_list":
            item = sel[1]
            self["detail_kicker"].setText(self.t("doctor_kicker"))
            if not item:
                self["detail_title"].setText(self.t("d_empty"))
                self["detail_meta"].setText("")
                self["detail_desc"].setText("")
                return
            st = item.get("status", "healthy")
            st_lbl = self.t("d_broken") if st == "broken" else (self.t("d_stopped") if st == "stopped" else self.t("d_healthy"))
            self["detail_title"].setText("%s  [%s]" % (to_e2_str(item.get("name", "")), st_lbl))
            self["detail_meta"].setText(
                "Status: %s   |   Scope: %s\nPath: %s"
                % (st_lbl, to_e2_str(item.get("scope", "Extensions")), to_e2_str(item.get("path", "")))
            )
            self["detail_desc"].setText(
                "Cause: %s\nAuto-Fix: %s"
                % (to_e2_str(item.get("reason", "")), to_e2_str(item.get("fix_summary", "")))
            )

    def _bgLiveVersionWorker(self, plugin):
        pid = plugin.get("id", "")
        try:
            live_v = fetch_live_plugin_version(plugin)
            if live_v and not self._is_closed:
                self._bg_ver_result = (pid, live_v)
        except Exception:
            pass
        finally:
            try:
                self._bg_ver_inflight.discard(pid)
            except Exception:
                pass

    def refreshSelectedPluginLiveVersion(self):
        if self.mode != "plugins" or self._is_closed:
            return
        sel = self._get_selected_pair()
        if not sel or not isinstance(sel[1], dict):
            return
        p = sel[1]
        pid = p.get("id", "")
        if not pid or pid in self._bg_ver_inflight:
            return
        with _LIVE_VER_LOCK:
            if pid in _LIVE_VER_CACHE:
                return
        self._bg_ver_inflight.add(pid)
        try:
            th = threading.Thread(target=self._bgLiveVersionWorker, args=(p,))
            th.daemon = True
            th.start()
            self.verApplyTimer.start(120, False)
        except Exception:
            self._bg_ver_inflight.discard(pid)

    def applyBgLiveVersion(self):
        if self._is_closed:
            try:
                self.verApplyTimer.stop()
            except Exception:
                pass
            return
        item = self._bg_ver_result
        if item is not None:
            self._bg_ver_result = None
            pid, live_v = item
            if self.mode == "plugins":
                try:
                    cur_list = list(self._entries)
                    changed = False
                    for i, row in enumerate(cur_list):
                        rp = row[1]
                        if isinstance(rp, dict) and rp.get("id") == pid:
                            rp["version"] = live_v
                            cur_list[i] = (self._format_plugin_row(rp), rp)
                            changed = True
                            break
                    if changed:
                        self._set_entries(cur_list, reset_idx=False)
                        self.updateInspector()
                except Exception:
                    pass
        if not self._bg_ver_inflight and self._bg_ver_result is None:
            try:
                self.verApplyTimer.stop()
            except Exception:
                pass

    def loadCategories(self):
        self.mode = "categories"
        self.current_hub = None
        self._clear_batch()
        entries = []
        for h_id, h_key, _h_desc, h_cats in PANEL_HUBS:
            h_total = sum([self._cat_counts.get(cid, 0) for cid in h_cats])
            if h_total > 0:
                entries.append(("  %s   [%d]" % (self.t(h_key), h_total), h_id))
        entries.append(("  %s" % self.t("hub_crash"), "__crash_doctor__"))
        entries.append(("  %s" % self.t("hub_cleaner"), "__orphan_cleaner__"))
        entries.append(("  %s" % self.t("hub_care"), "__system_care__"))
        entries.append(("  %s" % self.t("hub_web_lcd"), "__web_remote__"))
        entries.append(("  00. %s   [%d]" % (self.t("cat_all"), self._cat_counts.get("all", len(self.catalog))), "all"))
        self["list_title"].setText(self.t("hub_home_title") % len(self.catalog))
        self._set_entries(entries)
        self["key_red"].setText(self.t("exit"))
        self["key_green"].setText(self.t("open_cat"))
        self.applyStaticLabels()
        self.updateInspector()

    def loadHubCategories(self, hub_id):
        self.mode = "hub_categories"
        self.current_hub = hub_id
        self._clear_batch()
        hub_match = [h for h in PANEL_HUBS if h[0] == hub_id]
        if not hub_match:
            self.loadCategories()
            return
        _hid, h_key, _h_desc, h_cats = hub_match[0]
        entries = []
        for cat_id in h_cats:
            cat_meta = [c for c in CATEGORIES if c[0] == cat_id]
            count = self._cat_counts.get(cat_id, 0)
            if cat_meta and count > 0:
                entries.append(("  %s   [%d]" % (self.t(cat_meta[0][1]), count), cat_id))
        self["list_title"].setText(self.t(h_key))
        self._set_entries(entries)
        self["key_red"].setText(self.t("back"))
        self["key_green"].setText(self.t("open_cat"))
        self.applyStaticLabels()
        self.updateInspector()

    def loadSystemCareMenu(self):
        self.mode = "system_care"
        self._clear_batch()
        entries = [
            ("  [QR] %s" % self.t("care_web_remote"), "web_remote"),
            ("  [LC] %s" % self.t("care_lcd4linux"), "lcd4linux"),
            ("  [+]  %s" % self.t("cat_doctor"), "doctor"),
            ("  [X]  %s" % self.t("cat_uninstall"), "uninstall"),
            ("  [M]  %s" % self.t("care_ram"), "ram_boost"),
            ("  [F]  %s" % self.t("care_filter"), "quick_filter"),
        ]
        self["list_title"].setText(self.t("care_title"))
        self._set_entries(entries)
        self["key_red"].setText(self.t("back"))
        self["key_green"].setText(self.t("open_cat"))
        self.applyStaticLabels()
        self.updateInspector()

    def loadCrashDoctor(self):
        self.mode = "crash_doctor"
        self._clear_batch()
        logs = discover_crash_logs()
        self.crash_items = [analyze_crash_log_file(fp, fn, mt, kb, self.lang) for mt, fp, fn, kb in logs]
        entries = []
        for idx, dg in enumerate(self.crash_items):
            tag = "[LATEST]" if idx == 0 else ("[%s]" % dg.get("severity", "ERR"))
            lbl = "  %s  %s  —  %s (%s)" % (tag, dg.get("culprit", ""), dg.get("filename", ""), dg.get("mtime_str", ""))
            entries.append((lbl, dg))
        if not entries:
            entries.append(("  [OK]  %s" % self.t("crash_none"), None))
        self["list_title"].setText(self.t("crash_title") % len(self.crash_items))
        self._set_entries(entries)
        self["key_red"].setText(self.t("back"))
        self["key_green"].setText(self.t("crash_fix_btn"))
        self.applyStaticLabels()
        self.updateInspector()

    def onCrashFixMenu(self, diag):
        self.pending_crash_diag = diag
        act = diag.get("fix_action", "repair_pkg")
        tgt = diag.get("fix_target", "")
        opts = []
        if act == "open_cleaner":
            opts.append(("[1] Launch Deep Orphan Cleaner (Free Flash Now)", ("open_cleaner", "")))
        elif act == "install_module":
            opts.append(("[1] Install Missing Library: python3-%s" % tgt, ("install_module", tgt)))
        elif act == "reset_skin":
            opts.append(("[1] Reset to Default Safe Skin (Backup settings)", ("reset_skin", tgt)))
        elif act == "clean_pyc":
            opts.append(("[1] Purge Stale .pyc Bytecode & Recompile", ("clean_pyc", tgt)))
            opts.append(("[2] Safely Disable Crashing Plugin (Reversible)", ("disable_plugin", tgt)))
            opts.append(("[3] Permanently Delete Crashing Plugin Folder", ("remove_plugin", tgt)))
        elif act == "disable_plugin":
            opts.append(("[1] Safely Disable Crashing Plugin (Reversible)", ("disable_plugin", tgt)))
            opts.append(("[2] Purge .pyc Cache & Recompile Plugin", ("clean_pyc", tgt)))
            opts.append(("[3] Permanently Delete Crashing Plugin Folder", ("remove_plugin", tgt)))
        elif act == "ram_boost":
            opts.append(("[1] Run RAM & Cache Booster Now", ("ram_boost", "")))
        else:
            opts.append(("[1] Run System Package Check (opkg / apt)", ("repair_pkg", "")))
            opts.append(("[2] Reset to Default Safe Skin (If GUI loops)", ("reset_skin", "")))
        opts.append(("[*] Restart Enigma2 GUI Cleanly", ("restart_gui", "")))
        self.session.openWithCallback(
            self.onCrashFixChosen,
            ChoiceBox,
            title="AI Crash Doctor — Direct Fix for %s" % to_e2_str(diag.get("culprit", "")),
            list=opts,
        )

    def onCrashFixChosen(self, choice):
        if not choice:
            return
        act, tgt = choice[1]
        if act == "open_cleaner":
            self.loadOrphanCleaner()
            return
        if act == "ram_boost":
            self.onRamBoost()
            return
        if act == "restart_gui":
            self.onRestartGui()
            return
        cmd = build_crash_fix_cmd(act, tgt)
        self.runConsoleCmd("mizou1984 AI Crash Doctor — Executing Direct Fix", cmd, self.onCrashFixFinished)

    def onCrashFixFinished(self, *args):
        self.refreshHeaderInfo(force_stats=True)
        self.loadCrashDoctor()

    def loadOrphanCleaner(self):
        self.mode = "orphan_cleaner"
        self._clear_batch()
        self.cleaner_items = scan_deep_orphan_cleaner()
        total_mb = sum([it.get("mb", 0.0) for it in self.cleaner_items])
        total_cnt = sum([it.get("count", 0) for it in self.cleaner_items])
        entries = []
        for it in self.cleaner_items:
            lbl = "  %s  %s   [%.2f MB | %d]" % (it["tag"], it["title"], it["mb"], it["count"])
            entries.append((lbl, it))
        self["list_title"].setText(self.t("cleaner_title") % (total_mb, total_cnt))
        self._set_entries(entries)
        self["key_red"].setText(self.t("back"))
        self["key_green"].setText(self.t("cleaner_run_btn"))
        self.applyStaticLabels()
        self.updateInspector()

    def confirmOrphanClean(self, answer):
        items = list(self.pending_cleaner_items)
        self.pending_cleaner_items = []
        if not answer or not items:
            return
        cmd = build_orphan_clean_cmd(items)
        self.runConsoleCmd("mizou1984 Deep Orphan Cleaner — Surgical Cleanup", cmd, self.onOrphanCleanFinished)

    def onOrphanCleanFinished(self, *args):
        self.refreshHeaderInfo(force_stats=True)
        self.loadOrphanCleaner()

    def loadDoctorScan(self):
        self.mode = "doctor_list"
        self._clear_batch()
        self.doctor_items = scan_plugins_health(self.catalog)
        n_broken = len([x for x in self.doctor_items if x["status"] == "broken"])
        n_stopped = len([x for x in self.doctor_items if x["status"] == "stopped"])
        n_ok = len([x for x in self.doctor_items if x["status"] == "healthy"])
        entries = []
        for it in self.doctor_items:
            st = it["status"]
            if st == "broken":
                badge = "[! %s]" % self.t("d_broken")
            elif st == "stopped":
                badge = "[~ %s]" % self.t("d_stopped")
            else:
                badge = "[OK %s]" % self.t("d_healthy")
            short_reason = to_e2_str(it.get("reason", ""))
            if len(short_reason) > 48:
                short_reason = short_reason[:45] + "..."
            label = "  %s  %s  —  %s" % (badge, it["name"], short_reason) if st != "healthy" else "  %s  %s" % (badge, it["name"])
            entries.append((label, it))
        if not entries:
            entries.append(("  %s" % self.t("d_empty"), None))
        self["list_title"].setText(self.t("doctor_title") % (n_broken, n_stopped, n_ok))
        self._set_entries(entries)
        self["key_red"].setText(self.t("back"))
        self["key_green"].setText(self.t("doctor_repair"))
        self.applyStaticLabels()
        self.updateInspector()

    def onDoctorRepairFinished(self, *args):
        self.loadDoctorScan()

    def confirmRepairOne(self, answer):
        item = self.pending_repair_item
        self.pending_repair_item = None
        if not answer or not item:
            return
        cmd = build_plugin_repair_cmd(item)
        self.runConsoleCmd("mizou1984 Doctor — Repairing %s" % to_e2_str(item.get("name", "")), cmd, self.onDoctorRepairFinished)

    def confirmRepairAll(self, answer):
        if not answer:
            return
        cmd = build_repair_all_cmd(self.doctor_items)
        self.runConsoleCmd("mizou1984 Doctor — Auto-Repairing All Issues", cmd, self.onDoctorRepairFinished)

    def _build_grouped_plugin_entries(self, items, cat_id):
        fam_buckets = {}
        for p in items:
            fk = p.get("family") or ""
            if fk:
                fam_buckets.setdefault(fk, []).append(p)
        seen_fams = set()
        out = []
        pinned = []
        for p in items:
            if p.get("id") in INTERACTIVE_AUTO_PICON_IDS:
                pinned.append((self._format_plugin_row(p), p))
                continue
            fk = p.get("family") or ""
            if fk and len(fam_buckets.get(fk, [])) >= 2:
                if fk in seen_fams:
                    continue
                seen_fams.add(fk)
                f_items = fam_buckets[fk]
                ftitle = to_e2_str(p.get("family_title") or fk.upper())
                devs = []
                for x in f_items:
                    dn = to_e2_str(x.get("developer", ""))
                    if dn and dn not in devs:
                        devs.append(dn)
                sample_names = ", ".join([to_e2_str(x.get("name", "")) for x in f_items[:5]])
                fam_obj = {
                    "_is_family": True,
                    "family": fk,
                    "family_title": ftitle,
                    "name": ftitle,
                    "category": cat_id if cat_id != "all" else to_e2_str(f_items[0].get("category", "all")),
                    "developer": ", ".join(devs[:2]) + (" +%d" % (len(devs) - 2) if len(devs) > 2 else ""),
                    "version": "%d" % len(f_items),
                    "size": "%d Versions" % len(f_items),
                    "count": len(f_items),
                    "items": f_items,
                    "description": "%s (%d): %s" % (ftitle, len(f_items), sample_names),
                }
                out.append((self._format_plugin_row(fam_obj), fam_obj))
            else:
                out.append((self._format_plugin_row(p), p))
        out.sort(key=lambda pair: to_e2_str(pair[1].get("name", "")).lower())
        return pinned + out

    def loadPlugins(self, cat_id, family_key=None, family_title="", preserve_batch=False):
        self.mode = "plugins"
        self.current_category = cat_id
        self.current_family = family_key
        self.current_family_title = family_title
        if not preserve_batch:
            self._clear_batch()
        filtered = list(self._cat_plugins.get(cat_id, []))
        if family_key:
            fam_items = [p for p in filtered if (p.get("family") or "") == family_key]
            entries = [(self._format_plugin_row(p), p) for p in fam_items]
            ftitle = family_title or (fam_items[0].get("family_title") if fam_items else family_key)
            self["list_title"].setText(self.t("family_list_title") % (to_e2_str(ftitle), len(entries)))
        else:
            if cat_id in ("picons_feeds", "skins"):
                filtered = [p for p in filtered if p.get("id") != "skyblue-auto-picons"]
                filtered.insert(0, dict(AUTO_PICON_STUDIO_ITEM))
            entries = self._build_grouped_plugin_entries(filtered, cat_id)
            self["list_title"].setText(self.t("plugins_in_cat") % len(entries))
        self._set_entries(entries)
        self["key_red"].setText(self.t("back"))
        self["key_green"].setText(self.t("install"))
        self.applyStaticLabels()
        self.updateInspector()

    def loadUninstallMenu(self):
        self.mode = "uninstall_menu"
        self._clear_batch()
        entries = [
            ("  %s" % self.t("u_all"), "all"),
            ("  %s" % self.t("u_plugins"), "plugins"),
            ("  %s" % self.t("u_softcams"), "softcams"),
            ("  %s" % self.t("u_skins"), "skins"),
            ("  %s" % self.t("u_other"), "other_pkg"),
            ("  %s" % self.t("u_manual"), "manual"),
        ]
        self["list_title"].setText(self.t("uninstall_title"))
        self._set_entries(entries)
        self["key_red"].setText(self.t("back"))
        self["key_green"].setText(self.t("open_cat"))
        self.applyStaticLabels()
        self.updateInspector()

    def loadUninstallList(self, filter_kind):
        self.mode = "uninstall_list"
        self.current_uninstall_filter = filter_kind
        self._clear_batch()
        found = scan_installed_items(filter_kind)
        entries = [(self._format_uninstall_row(item), item) for item in found]
        if not entries:
            entries.append(("  %s" % self.t("u_empty"), None))
        self["list_title"].setText(self.t("uninstall_list_title") % len(found))
        self._set_entries(entries)
        self["key_red"].setText(self.t("back"))
        self["key_green"].setText(self.t("remove"))
        self.applyStaticLabels()
        self.updateInspector()

    def onUninstallFinished(self, *args):
        self._clear_batch()
        self.loadUninstallList(self.current_uninstall_filter)

    def confirmRemoveItem(self, answer):
        item = self.pending_remove_item
        self.pending_remove_item = None
        if not answer or not item:
            return
        cmd = build_remove_command(item)
        self.runConsoleCmd(self.t("u_console_title") % to_e2_str(item.get("name", "")), cmd, self.onUninstallFinished)

    def openAutoPiconWizard(self):
        sats = scan_receiver_satellites()
        if not sats:
            self.session.open(
                MessageBox,
                "No satellite channels found in /etc/enigma2/lamedb!\n\nPlease run a satellite channel scan or install a channel list first.",
                MessageBox.TYPE_WARNING,
                timeout=6,
            )
            return
        self._autopicon_sats = sats
        total_ch = sum([len(s["channels"]) for s in sats])
        opts = [
            ("[ALL] All Installed Satellites (%d Satellites | %d Channels)" % (len(sats), total_ch), "ALL")
        ]
        for s in sats:
            opts.append(("    %s (%s)  —  %d Channels" % (s["name"], s["orb"], len(s["channels"])), s["orb"]))
        self.session.openWithCallback(
            self.onAutoPiconSatChosen,
            ChoiceBox,
            title="Auto-Picon Studio — Detected %d Installed Satellites" % len(sats),
            list=opts,
        )

    def onAutoPiconSatChosen(self, choice):
        if not choice:
            return
        self._autopicon_selected_sat = choice[1]
        opts = [
            ("1. Dark Transparent (220x132 GitHub picons + PanelAIO + Badge Fallback)", ("dark.on.transparent", True)),
            ("2. Dark Reflection (220x132 GitHub picons + PanelAIO + Badge Fallback)", ("dark.on.reflection", True)),
            ("3. Light Transparent (220x132 GitHub picons + PanelAIO + Badge Fallback)", ("light.on.transparent", True)),
            ("4. Official Online Picons Only (picons/picons + PanelAIO)", ("dark.on.transparent", False)),
            ("5. Instant Offline Generator Only (220x132 Name + Sat Badge)", ("offline_only", True)),
        ]
        self.session.openWithCallback(
            self.onAutoPiconStyleChosen,
            ChoiceBox,
            title="Select Picon Source & Style (220x132 PNG):",
            list=opts,
        )

    def onAutoPiconStyleChosen(self, choice):
        if not choice:
            return
        self._autopicon_style, self._autopicon_fallback = choice[1]
        dirs = []
        if os.path.isdir("/media/usb"):
            dirs.append(("/media/usb/picon  (USB Stick — Recommended)", "/media/usb/picon"))
        if os.path.isdir("/media/hdd"):
            dirs.append(("/media/hdd/picon  (HDD)", "/media/hdd/picon"))
        dirs.append(("/usr/share/enigma2/picon  (Internal Flash)", "/usr/share/enigma2/picon"))
        dirs.append(("/picon  (Root Standard Folder)", "/picon"))
        self.session.openWithCallback(
            self.onAutoPiconDestChosen,
            ChoiceBox,
            title="Select Destination Picon Folder:",
            list=dirs,
        )

    def onAutoPiconDestChosen(self, choice):
        if not choice:
            return
        dest = choice[1]
        sat_sel = getattr(self, "_autopicon_selected_sat", "ALL")
        style = getattr(self, "_autopicon_style", "dark.on.transparent")
        use_fb = getattr(self, "_autopicon_fallback", True)
        sats = getattr(self, "_autopicon_sats", [])
        targets = []
        sat_list = []
        for s in sats:
            if sat_sel == "ALL" or s["orb"] == sat_sel:
                sat_list.append(s["orb"])
                targets.extend(s["channels"])
        if not targets:
            return
        worker_py = "/tmp/mizou1984_autopicon.py"
        job_json = "/tmp/mizou1984_picon_job.json"
        try:
            with open(worker_py, "w") as wf:
                wf.write(AUTO_PICON_WORKER_PY)
            with open(job_json, "w") as jf:
                json.dump({"targets": targets, "style": style, "fallback": use_fb, "dest": dest, "sats": sat_list}, jf)
        except Exception as e:
            self.session.open(MessageBox, "Error preparing Auto-Picon job: %s" % e, MessageBox.TYPE_ERROR, timeout=5)
            return
        cmd = 'if command -v python3 >/dev/null 2>&1; then python3 %s %s; else python %s %s; fi' % (worker_py, job_json, worker_py, job_json)
        self._pending_needs_gui_restart = False
        self.runConsoleCmd("SkyBlue Auto-Picon Studio — %s (%d Channels)" % (sat_sel, len(targets)), cmd)

    def openWebRemoteScreen(self):
        self.session.open(Mizou1984WebRemoteScreen, self.catalog, self.detected_box or "Enigma2 Receiver", self.theme_id)

    def openLcd4linuxMenu(self):
        opts = [(title, pid) for pid, title, _body in LCD4LINUX_PRESETS]
        self.session.openWithCallback(
            self.onLcd4linuxPresetChosen,
            ChoiceBox,
            title="mizou1984 Lcd4linux — Color Front-Panel LCD Presets",
            list=opts,
        )

    def onLcd4linuxPresetChosen(self, choice):
        if not choice:
            return
        cmd = build_lcd4linux_preset_cmd(choice[1])
        def _after_lcd(_rc=0):
            st = reload_lcd4linux_live()
            EXEC_JOB_MGR._append_chunk("[mizou1984] Live LCD4linux reload status: %s\n" % st)
        self.runConsoleCmd("mizou1984 — Applying Lcd4linux Front LCD Preset", cmd, callback=_after_lcd)

    def openRateSelectedPlugin(self):
        sel = self._get_selected_pair()
        if self.mode != "plugins" or not sel or not isinstance(sel[1], dict) or sel[1].get("_is_family"):
            self.session.open(MessageBox, "Select a plugin inside any category first, then press MENU to rate compatibility.", MessageBox.TYPE_INFO, timeout=4)
            return
        p = sel[1]
        self.pending_rate_plugin = p
        opts = [
            ("[OK] Works on my Image (%s / %s)" % (BOX_IMAGE_ID.upper(), BOX_PY_SHORT), True),
            ("[X]  Not Working on my Image (%s / %s)" % (BOX_IMAGE_ID.upper(), BOX_PY_SHORT), False),
        ]
        self.session.openWithCallback(
            self.onRatePluginChosen,
            ChoiceBox,
            title="Compatibility Rating: %s" % to_e2_str(p.get("name", p.get("id", ""))),
            list=opts,
        )

    def onRatePluginChosen(self, choice):
        p = getattr(self, "pending_rate_plugin", None)
        self.pending_rate_plugin = None
        if not choice or not p:
            return
        save_local_compat_vote(p.get("id", ""), bool(choice[1]))
        self.updateInspector()
        self.session.open(
            MessageBox,
            "Saved your compatibility rating for %s on %s!" % (to_e2_str(p.get("name", "")), BOX_IMAGE_ID.upper()),
            MessageBox.TYPE_INFO,
            timeout=3,
        )

    def onOpenMenu(self):
        theme_name = PANEL_THEMES.get(self.theme_id, PANEL_THEMES["midnight_cyan"])["name"]
        choices = []
        if EXEC_JOB_MGR.running or EXEC_JOB_MGR.finished:
            choices.append((self.t("m_bg_task"), "bg_task"))
        if self.mode in ("plugins", "uninstall_list"):
            choices.append((self.t("m_batch_toggle"), "batch_toggle"))
            choices.append((self.t("m_batch_all"), "batch_all"))
            if len(self.batch_order) > 0:
                choices.append((self.t("m_batch_run") % len(self.batch_order), "batch_run"))
                choices.append((self.t("m_batch_clear") % len(self.batch_order), "batch_clear"))
        choices.extend([
            (self.t("m_auto_picons"), "auto_picons"),
            (self.t("m_web_remote"), "web_remote"),
            (self.t("m_lcd4linux"), "lcd4linux"),
            (self.t("m_crash_doctor"), "crash_doctor"),
            (self.t("m_deep_cleaner"), "orphan_cleaner"),
        ])
        if self.mode == "plugins":
            choices.append((self.t("m_rate_plugin"), "rate_plugin"))
        choices.extend([
            (self.t("m_doctor"), "doctor"),
            (self.t("m_uninstall"), "uninstall"),
            (self.t("m_quick_filter"), "quick_filter"),
            (self.t("m_ram_boost"), "ram_boost"),
            (self.t("m_clean_junk"), "clean_junk"),
            (self.t("m_lang") % get_lang_name(self.lang), "lang"),
            (self.t("m_theme") % theme_name, "theme"),
            (self.t("m_layout") % get_layout_name(self.layout_id), "layout"),
            (self.t("m_update"), "update"),
            (self.t("m_upgrade"), "upgrade"),
            (self.t("m_restart_gui"), "restart_gui"),
            (self.t("m_about"), "about"),
        ])
        self.session.openWithCallback(
            self.onMenuChoice,
            ChoiceBox,
            title=self.t("menu_title"),
            list=choices,
        )

    def onMenuChoice(self, choice):
        if not choice:
            return
        action = choice[1]
        if action == "bg_task":
            self.session.openWithCallback(self.onConsoleClosed, Mizou1984Console, title=EXEC_JOB_MGR.title or "Background Task", theme_id=self.theme_id, attach_only=True)
        elif action == "auto_picons":
            self.openAutoPiconWizard()
        elif action == "batch_toggle":
            self.onToggleBatchSelect()
        elif action == "batch_all":
            self.onBatchSelectAll()
        elif action == "batch_clear":
            self.onBatchClearAll()
        elif action == "batch_run":
            self.executeBatchAction()
        elif action == "web_remote":
            self.openWebRemoteScreen()
        elif action == "lcd4linux":
            self.openLcd4linuxMenu()
        elif action == "rate_plugin":
            self.openRateSelectedPlugin()
        elif action == "crash_doctor":
            self.loadCrashDoctor()
        elif action == "orphan_cleaner":
            self.loadOrphanCleaner()
        elif action == "doctor":
            self.loadDoctorScan()
        elif action == "uninstall":
            self.loadUninstallMenu()
        elif action == "quick_filter":
            self.onQuickFilter()
        elif action == "ram_boost":
            self.onRamBoost()
        elif action == "clean_junk":
            self.onCleanJunk()
        elif action == "lang":
            opts = [
                ("%s  %s" % ("*" if lid == self.lang else " ", lname), lid)
                for lid, lname in PANEL_LANGUAGES
            ]
            self.session.openWithCallback(
                self.onLanguageSelected,
                ChoiceBox,
                title=self.t("choose_lang"),
                list=opts,
            )
        elif action == "theme":
            opts = [
                ("%s  %s" % ("*" if tid == self.theme_id else " ", PANEL_THEMES[tid]["name"]), tid)
                for tid in PANEL_THEME_ORDER
            ]
            self.session.openWithCallback(
                self.onThemeSelected,
                ChoiceBox,
                title=self.t("choose_theme"),
                list=opts,
            )
        elif action == "layout":
            opts = [
                ("%s  %s" % ("*" if lid == self.layout_id else " ", lname), lid)
                for lid, lname in PANEL_LAYOUTS
            ]
            self.session.openWithCallback(
                self.onLayoutSelected,
                ChoiceBox,
                title=self.t("choose_layout"),
                list=opts,
            )
        elif action == "update":
            self.onCheckStoreUpdate()
        elif action == "upgrade":
            self.onSystemUpgrade()
        elif action == "restart_gui":
            self.onRestartGui()
        elif action == "about":
            self.onShowAbout()

    def onQuickFilter(self):
        opts = [
            ("A - E  (Alphabetical)", "ae"),
            ("F - K  (Alphabetical)", "fk"),
            ("L - R  (Alphabetical)", "lr"),
            ("S - Z  (Alphabetical)", "sz"),
            ("Quran & Islamic  (mizouh / Mawaqit / Ramadan)", "quran"),
            ("Skins  (Luka-FHD / Maxy Pro / HD Glass 17 / KravenHD / Fury)", "skins"),
            ("IPTV  (ES IPTV / HasBahCa / JediMakerXtream / XCplugin / XStreamity)", "iptv"),
            ("Softcams & BISS  (Ciefp OSCam / E2Biss / BissFeedAutoKey / SoftCam)", "softcams"),
            ("MultiBoot & Ready Backups  (NeoBoot 9x / BarryAllen / SuperBackupImages)", "multiboot_backup"),
            ("Football & Live Scores  (FootOnsat / SkyBlue Football / Live Score)", "sports"),
        ]
        self.session.openWithCallback(
            self.onQuickFilterSelected,
            ChoiceBox,
            title=self.t("choose_filter"),
            list=opts,
        )

    def onQuickFilterSelected(self, choice):
        if not choice:
            return
        label_txt, fkey = choice[0], choice[1]
        items = []
        for p in self._cat_plugins.get("all", self.catalog):
            pname = to_e2_str(p.get("name", p.get("id", ""))).strip()
            low = (pname + " " + to_e2_str(p.get("id", ""))).lower()
            first = pname[0].upper() if pname else ""
            if fkey == "ae" and "A" <= first <= "E":
                items.append(p)
            elif fkey == "fk" and "F" <= first <= "K":
                items.append(p)
            elif fkey == "lr" and "L" <= first <= "R":
                items.append(p)
            elif fkey == "sz" and "S" <= first <= "Z":
                items.append(p)
            elif fkey == "quran" and any(k in low for k in ("quran", "mawaqit", "ramadan", "islamic")):
                items.append(p)
            elif fkey == "skins" and p.get("category") == "skins":
                items.append(p)
            elif fkey == "iptv" and p.get("category") == "iptv":
                items.append(p)
            elif fkey == "softcams" and p.get("category") == "softcams":
                items.append(p)
            elif fkey == "multiboot_backup" and p.get("category") in ("multiboot", "backup"):
                items.append(p)
            elif fkey == "sports" and p.get("category") == "sports_media":
                items.append(p)
        self.mode = "plugins"
        self.current_category = "all"
        self.current_family = None
        self.current_family_title = ""
        self._clear_batch()
        entries = [(self._format_plugin_row(p), p) for p in items]
        self["list_title"].setText(self.t("filter_title") % (label_txt.split("  ")[0], len(entries)))
        self._set_entries(entries)
        self["key_red"].setText(self.t("back"))
        self["key_green"].setText(self.t("install"))
        self.applyStaticLabels()
        self.updateInspector()

    def onMaintenanceFinished(self, *args):
        self.refreshHeaderInfo(force_stats=True)

    def onRamBoost(self):
        cmd = (
            'echo "============================================================"; '
            'echo "[mizou1984] RAM & Cache Booster — Freeing Memory..."; '
            'echo "============================================================"; '
            'echo "[Before] Memory:"; '
            '(free -m 2>/dev/null || free 2>/dev/null || true); '
            'sync; '
            'echo 3 > /proc/sys/vm/drop_caches 2>/dev/null || true; '
            'echo "------------------------------------------------------------"; '
            'echo "[After] Memory:"; '
            '(free -m 2>/dev/null || free 2>/dev/null || true); '
            'echo "[mizou1984] RAM & Cache Boost Complete!"'
        )
        self.runConsoleCmd("mizou1984 — RAM & Cache Booster", cmd, self.onMaintenanceFinished)

    def onCleanJunk(self):
        cmd = (
            'echo "============================================================"; '
            'echo "[mizou1984] Cleaning Temp, Package Cache & Old Crash Logs..."; '
            'echo "============================================================"; '
            'echo "[Before] Internal Flash:"; '
            'df -h / /usr 2>/dev/null | head -n 4; '
            'rm -f /tmp/*.ipk /tmp/*.deb /tmp/*.tar.gz /tmp/*.tgz /tmp/*.sh /tmp/mizou1984_*.log /tmp/mizou1984_*.tmp 2>/dev/null || true; '
            'rm -rf /var/cache/opkg/* /var/lib/opkg/tmp/* 2>/dev/null || true; '
            'if command -v apt-get >/dev/null 2>&1; then apt-get clean 2>/dev/null || true; fi; '
            'for d in /home/root/logs /media/hdd /tmp; do '
            'if [ -d "$d" ]; then '
            'ls -1t "$d"/enigma2_crash_*.log 2>/dev/null | tail -n +2 | while IFS= read -r f; do rm -f "$f"; done; '
            'fi; done; '
            'sync; '
            'echo "------------------------------------------------------------"; '
            'echo "[After] Internal Flash:"; '
            'df -h / /usr 2>/dev/null | head -n 4; '
            'echo "[mizou1984] Temp, Cache & Old Crash Logs Cleaned!"'
        )
        self.runConsoleCmd("mizou1984 — Flash & Junk Cleaner", cmd, self.onMaintenanceFinished)

    def onRestartGui(self):
        self.session.openWithCallback(
            self.confirmRestartGui,
            MessageBox,
            self.t("restart_confirm"),
            MessageBox.TYPE_YESNO,
        )

    def confirmRestartGui(self, answer):
        if not answer:
            return
        cmd = (
            'echo "[mizou1984] Restarting Enigma2 GUI cleanly..."; '
            'sync; sleep 1; '
            '(wget -qO- "http://127.0.0.1/web/powerstate?newstate=3" >/dev/null 2>&1 || true); '
            '(sleep 2; if [ -f /var/lib/dpkg/status ]; then systemctl restart enigma2; else killall -9 enigma2; fi) >/dev/null 2>&1 &'
        )
        self.runConsoleCmd("mizou1984 — Restarting Enigma2 GUI", cmd)

    def onLanguageSelected(self, choice):
        if not choice:
            return
        new_lang = choice[1]
        if new_lang in TRANSLATIONS:
            self.lang = new_lang
            save_panel_settings(self.lang, self.theme_id, self.layout_id)
            self.applyStaticLabels()
            self.refreshHeaderInfo()
            if self.mode == "categories":
                self.loadCategories()
            elif self.mode == "plugins":
                self.loadPlugins(self.current_category, family_key=self.current_family, family_title=self.current_family_title, preserve_batch=True)
            elif self.mode == "doctor_list":
                self.loadDoctorScan()
            elif self.mode == "uninstall_menu":
                self.loadUninstallMenu()
            elif self.mode == "uninstall_list":
                self.loadUninstallList(self.current_uninstall_filter)

    def onThemeSelected(self, choice):
        if not choice:
            return
        new_theme = choice[1]
        if new_theme in PANEL_THEMES and new_theme != self.theme_id:
            self.theme_id = new_theme
            save_panel_settings(self.lang, self.theme_id, self.layout_id)
            self.close("reopen")

    def onLayoutSelected(self, choice):
        if not choice:
            return
        new_layout = choice[1]
        if new_layout in [x[0] for x in PANEL_LAYOUTS] and new_layout != self.layout_id:
            self.layout_id = new_layout
            save_panel_settings(self.lang, self.theme_id, self.layout_id)
            self.close("reopen")

    def onShowAbout(self):
        py_ver = "%d.%d" % (sys.version_info[0], sys.version_info[1])
        pkg_type = "DreamOS (dpkg)" if IS_DREAMOS else "OE-Alliance / OpenPLi (opkg)"
        theme_name = PANEL_THEMES.get(self.theme_id, PANEL_THEMES["midnight_cyan"])["name"]
        self.session.open(
            MessageBox,
            "mizou1984 E2 Store v%s\n%s\n\nPlugins: %d verified official sources\nSystem: %s | Python %s\nLanguage: %s | Theme: %s\nLayout: %s\nAuto-Update: Active (%s)"
            % (
                PLUGIN_VERSION,
                BRAND_MARK,
                len(self.catalog),
                pkg_type,
                py_ver,
                get_lang_name(self.lang),
                theme_name,
                get_layout_name(self.layout_id),
                AUTO_SCHEDULE,
            ),
            MessageBox.TYPE_INFO,
        )

    def onSystemUpgrade(self):
        cmd = "apt-get update && apt-get upgrade -y" if IS_DREAMOS else "opkg update && opkg upgrade"
        self.runConsoleCmd("mizou1984 Store — System Feed Upgrade", cmd, self.onMaintenanceFinished)

    def openImageBrowser(self, plugin):
        self.current_image_id = plugin.get("id")
        self.current_image_title = to_e2_str(plugin.get("name", self.current_image_id))
        self.current_image_brand = None
        self.current_image_box = None
        self._clear_batch()
        next_mode, items, title = fetch_image_step1(self.current_image_id)
        self.image_has_brands = (next_mode == "image_brands")
        self.mode = next_mode
        entries = [("  %s" % to_e2_str(it["label"]), it) for it in items]
        if not entries:
            entries = [("  No receivers returned — check internet connection", None)]
        self["list_title"].setText(title)
        self._set_entries(entries)
        self["key_red"].setText(self.t("back"))
        self["key_green"].setText(self.t("open_cat"))
        self.applyStaticLabels()
        self.updateInspector()

    def openImageBrand(self, brand_item):
        self.current_image_brand = brand_item
        self._clear_batch()
        next_mode, items, title = fetch_image_boxes_for_brand(self.current_image_id, brand_item)
        self.mode = next_mode
        entries = [("  %s" % to_e2_str(it["label"]), it) for it in items]
        if not entries:
            entries = [("  No receivers found for this brand", None)]
        self["list_title"].setText(title)
        self._set_entries(entries)
        self["key_red"].setText(self.t("back"))
        self["key_green"].setText(self.t("install") if next_mode == "image_builds" else self.t("open_cat"))
        self.applyStaticLabels()
        self.updateInspector()

    def openImageBuilds(self, box_item):
        self.current_image_box = box_item
        self._clear_batch()
        builds = fetch_image_builds(self.current_image_id, box_item)
        self.mode = "image_builds"
        entries = [("  %s" % to_e2_str(b["label"]), b) for b in builds]
        if not entries:
            entries = [("  No .zip builds found for %s" % to_e2_str(box_item.get("label", "")), None)]
        self["list_title"].setText("%s — %s (%d)" % (self.current_image_title, to_e2_str(box_item.get("key", "")), len(builds)))
        self._set_entries(entries)
        self["key_red"].setText(self.t("back"))
        self["key_green"].setText(self.t("install"))
        self.applyStaticLabels()
        self.updateInspector()

    def askImageSaveDir(self, build_item):
        self.pending_image_build = build_item
        dirs = []
        if os.path.isdir("/media/hdd"):
            dirs.append(("/media/hdd/images  (HDD — FlashOnline / MultiBoot)", "/media/hdd/images"))
            dirs.append(("/media/hdd/imagebackups  (EGAMI / OpenBH MultiBoot)", "/media/hdd/imagebackups"))
        if os.path.isdir("/media/usb"):
            dirs.append(("/media/usb/images  (USB — FlashOnline / MultiBoot)", "/media/usb/images"))
        dirs.append(("/tmp  (Temporary RAM)", "/tmp"))
        self.session.openWithCallback(
            self.onImageSaveDirChosen,
            ChoiceBox,
            title="Save %s to:" % to_e2_str(build_item.get("filename", "image.zip")),
            list=dirs,
        )

    def onImageSaveDirChosen(self, choice):
        build_item = self.pending_image_build
        self.pending_image_build = None
        if not choice or not build_item:
            return
        target_dir = choice[1]
        fname = re.sub(r"[^A-Za-z0-9._-]", "_", to_e2_str(build_item.get("filename", "enigma2_image.zip")))
        url = to_e2_str(build_item.get("url", ""))
        dest = os.path.join(target_dir, fname)
        cmd = (
            'mkdir -p "%s" && '
            'echo "============================================================" && '
            'echo "[mizou1984] Downloading Official Image: %s" && '
            'echo "[mizou1984] Destination: %s" && '
            'echo "============================================================" && '
            '(curl -fSLk --connect-timeout 25 -o "%s" "%s" || wget --no-check-certificate -O "%s" "%s") && '
            'ls -lh "%s" && '
            'echo "[mizou1984] DOWNLOAD COMPLETE! Ready to flash via FlashOnline / MultiBoot!"'
        ) % (target_dir, fname, dest, dest, url, dest, url, dest)
        self.runConsoleCmd("mizou1984 — Downloading %s" % fname, cmd)

    def handleBackupAction(self, plugin):
        pid = plugin.get("id", "")
        if pid == "backup-jakitaki-pack-hub":
            opts = [
                ("01. JAKITAKI Full Curated Stack (SuperBackupImages + AJPanel + Channels)", "jaki_full"),
                ("02. JAKITAKI MultiSat Channels + Chocholousek Picons + Fury-FHD", "jaki_visual"),
                ("03. JAKITAKI Softcam Pack (OSCam-ICam + SoftCam.Key + E2iPlayer)", "jaki_cam"),
            ]
            self.session.openWithCallback(
                self.onCuratedBackupPackChosen,
                ChoiceBox,
                title="JAKITAKI Tested Backups — Select Preset Pack",
                list=opts,
            )
            return
        if pid == "backup-pavel-ciefp-hub":
            opts = [
                ("01. Pavel Cief Full Pack (CiefpSettingsDownloader + CiefpPlugins)", "ciefp_full"),
                ("02. Pavel Cief Motor Channels + CiefpOscamEditor + Picons", "ciefp_channels"),
                ("03. SuperBackupImages Ready Tested Multi-Image Hub", "ciefp_hub"),
            ]
            self.session.openWithCallback(
                self.onCuratedBackupPackChosen,
                ChoiceBox,
                title="Pavel Cief (ciefp) Tested Backups — Select Preset Pack",
                list=opts,
            )
            return
        if pid == "backup-restore-now":
            archives = []
            for base_dir in ("/media/hdd/mizou1984_backups", "/media/usb/mizou1984_backups", "/tmp/mizou1984_backups"):
                if os.path.isdir(base_dir):
                    try:
                        for fn in os.listdir(base_dir):
                            if fn.endswith(".tar.gz"):
                                full = os.path.join(base_dir, fn)
                                try:
                                    st = os.stat(full)
                                    sz_kb = max(1, int(st.st_size // 1024))
                                    archives.append((st.st_mtime, "%s  (%d KB)  [%s]" % (fn, sz_kb, base_dir), full))
                                except Exception:
                                    archives.append((0, "%s  [%s]" % (fn, base_dir), full))
                    except Exception:
                        pass
            archives.sort(key=lambda x: x[0], reverse=True)
            if not archives:
                self.session.open(
                    MessageBox,
                    "No saved backup archives found in:\n/media/hdd/mizou1984_backups\n/media/usb/mizou1984_backups\n\nCreate a backup first from the Backup category.",
                    MessageBox.TYPE_INFO,
                    timeout=7,
                )
                return
            choices = [(label, path) for _mt, label, path in archives[:25]]
            self.session.openWithCallback(
                self.onRestoreArchiveSelected,
                ChoiceBox,
                title="mizou1984 Restore — Select Backup Archive",
                list=choices,
            )
            return

        self.pending_backup_plugin = plugin
        if pid == "backup-full-image-now":
            targets = []
            if os.path.isdir("/media/hdd"):
                targets.append(("Full Image Backup -> /media/hdd (HDD)", "hdd"))
            if os.path.isdir("/media/usb"):
                targets.append(("Full Image Backup -> /media/usb (USB)", "usb"))
            if not targets:
                targets.append(("Install / Run BackupSuite (Auto)", "hdd"))
            self.session.openWithCallback(
                self.onBackupTargetChosen,
                ChoiceBox,
                title="Full Image Backup — Select Destination",
                list=targets,
            )
            return

        dirs = []
        if os.path.isdir("/media/hdd"):
            dirs.append(("/media/hdd/mizou1984_backups  (HDD — Recommended)", "/media/hdd/mizou1984_backups"))
        if os.path.isdir("/media/usb"):
            dirs.append(("/media/usb/mizou1984_backups  (USB)", "/media/usb/mizou1984_backups"))
        dirs.append(("/tmp/mizou1984_backups  (Temporary RAM)", "/tmp/mizou1984_backups"))
        self.session.openWithCallback(
            self.onBackupTargetChosen,
            ChoiceBox,
            title="%s — Save Backup To:" % to_e2_str(plugin.get("name", "Backup")),
            list=dirs,
        )

    def onCuratedBackupPackChosen(self, choice):
        if not choice:
            return
        pk = choice[1]
        if pk == "jaki_full":
            cmd = 'wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/superbackupimages/superbackupimages.sh -O - | /bin/sh; wget -q "--no-check-certificate" https://raw.githubusercontent.com/biko-73/AjPanel/main/installer.sh -O - | /bin/sh'
        elif pk == "jaki_visual":
            cmd = 'wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/ciefp/ciefp.sh -O - | /bin/sh; wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/chocholousekpicons/chocholousekpicons.sh -O - | /bin/sh'
        elif pk == "jaki_cam":
            cmd = 'wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/oscam/oscam.sh -O - | /bin/sh; wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/e2iplayer/e2iplayer.sh -O - | /bin/sh'
        elif pk == "ciefp_full":
            cmd = 'wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpSettingsDownloader/main/installer.sh -O - | /bin/sh; wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpPlugins/main/installer.sh -O - | /bin/sh'
        elif pk == "ciefp_channels":
            cmd = 'wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/ciefp/ciefp.sh -O - | /bin/sh; wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpOscamEditor/main/installer.sh -O - | /bin/sh'
        else:
            cmd = 'wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/superbackupimages/superbackupimages.sh -O - | /bin/sh'
        self.runConsoleCmd("mizou1984 — Installing %s" % choice[0][:42], cmd, self.onInstallFinished)

    def onBackupTargetChosen(self, choice):
        plugin = getattr(self, "pending_backup_plugin", None)
        self.pending_backup_plugin = None
        if not choice or not plugin:
            return
        pid = plugin.get("id", "")
        target = choice[1]
        if pid == "backup-full-image-now":
            cmd = (
                'if [ -x /usr/lib/enigma2/python/Plugins/Extensions/BackupSuite/backup.sh ]; then '
                'echo "[mizou1984] Starting Full Image Backup to %s..."; '
                'sh /usr/lib/enigma2/python/Plugins/Extensions/BackupSuite/backup.sh %s; '
                'else echo "[mizou1984] Installing BackupSuite for Full Image Backup..."; '
                'wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/backupsuite/backupsuite.sh -O - | /bin/sh; '
                'if [ -x /usr/lib/enigma2/python/Plugins/Extensions/BackupSuite/backup.sh ]; then '
                'sh /usr/lib/enigma2/python/Plugins/Extensions/BackupSuite/backup.sh %s; fi; fi'
            ) % (target, target, target)
            self.runConsoleCmd("mizou1984 — Full Image Backup (%s)" % target.upper(), cmd)
            return

        if pid == "backup-channels-now":
            prefix = "mizou_channels"
            paths = "/etc/enigma2/lamedb* /etc/enigma2/*.tv /etc/enigma2/*.radio /etc/enigma2/bouquets.* /etc/enigma2/blacklist /etc/enigma2/whitelist /etc/tuxbox/satellites.xml"
            prep = ""
        elif pid == "backup-emus-subs-now":
            prefix = "mizou_emus_subs"
            paths = "/etc/tuxbox/config /usr/keys /var/keys /etc/CCcam.cfg /etc/enigma2/xstreamity /etc/enigma2/jediplaylists /etc/enigma2/MultiStalkerPro.json /etc/enigma2/iptosat.json /etc/enigma2/e2m3u2bouquet"
            prep = ""
        else:
            prefix = "mizou_all_backup"
            paths = "/etc/enigma2 /etc/tuxbox/config /usr/keys /var/keys /etc/CCcam.cfg /etc/mizou1984_store"
            prep = "(opkg list-installed > /etc/enigma2/installed_packages.txt 2>/dev/null || dpkg -l > /etc/enigma2/installed_packages.txt 2>/dev/null || true); "

        cmd = (
            'mkdir -p "%s"; TS=$(date +%%Y%%m%%d_%%H%%M); OUT="%s/%s_$TS.tar.gz"; '
            '%s'
            'echo "[mizou1984] Creating backup: $OUT ..."; '
            'tar -czf "$OUT" %s 2>/dev/null || true; '
            'if [ -s "$OUT" ]; then ls -lh "$OUT" && echo "[mizou1984] BACKUP COMPLETE! Saved safely."; '
            'else echo "[mizou1984] Backup failed — check free space on %s"; fi'
        ) % (target, target, prefix, prep, paths, target)
        self.runConsoleCmd("mizou1984 — %s" % to_e2_str(plugin.get("name", "Backup")), cmd)

    def onRestoreArchiveSelected(self, choice):
        if not choice:
            return
        self.pending_restore_path = choice[1]
        self.session.openWithCallback(
            self.confirmRestoreArchive,
            MessageBox,
            "Restore backup archive:\n\n%s\n\nExisting channel lists / configs in this archive will be restored. Continue?" % choice[1],
            MessageBox.TYPE_YESNO,
        )

    def confirmRestoreArchive(self, answer):
        path = getattr(self, "pending_restore_path", None)
        self.pending_restore_path = None
        if not answer or not path:
            return
        cmd = (
            'echo "[mizou1984] Restoring backup: %s ..."; '
            'tar -xzf "%s" -C / && '
            '(wget -qO- "http://127.0.0.1/web/servicelistreload?mode=0" >/dev/null 2>&1 || true) && '
            'echo "[mizou1984] RESTORE COMPLETE! Restart Enigma2 GUI if needed."'
        ) % (path, path)
        self.runConsoleCmd("mizou1984 — Restoring Backup", cmd)

    def executeBatchAction(self):
        if not self.batch_order:
            return
        items = [self.batch_selected[k] for k in self.batch_order if k in self.batch_selected]
        if not items:
            return
        if self.mode == "plugins":
            free_mb = get_free_flash_mb("/", force=True)
            heavy_cats = ("skins", "picons_feeds", "bootlogos", "multiboot", "panels", "images")
            min_mb = 25 if any(p.get("category") in heavy_cats for p in items) else 15
            if free_mb is not None and free_mb < float(min_mb):
                self.session.openWithCallback(
                    self.confirmBatchInstall,
                    MessageBox,
                    "LOW FLASH WARNING: %.1f MB free (Recommended: %d MB)!\n\nBatch Install %d selected plugins anyway?"
                    % (free_mb, min_mb, len(items)),
                    MessageBox.TYPE_YESNO,
                )
                return
            self.session.openWithCallback(
                self.confirmBatchInstall,
                MessageBox,
                "Install %d selected plugin(s) together now?\n\nYou can press YELLOW to Hide and watch TV while installing." % len(items),
                MessageBox.TYPE_YESNO,
            )
        elif self.mode == "uninstall_list":
            self.session.openWithCallback(
                self.confirmBatchRemove,
                MessageBox,
                "Permanently remove %d selected item(s) now?" % len(items),
                MessageBox.TYPE_YESNO,
            )

    def confirmBatchInstall(self, answer):
        if not answer or not self.batch_order:
            return
        items = [self.batch_selected[k] for k in self.batch_order if k in self.batch_selected]
        self._clear_batch()
        self.loadPlugins(self.current_category, family_key=self.current_family, family_title=self.current_family_title)
        if items:
            self._pending_needs_gui_restart = any(
                bool(p.get("restart", False))
                or p.get("category") in ("panels", "skins", "plugins_hub", "iptv", "sports_media", "epg_subtitles", "system_tools")
                for p in items
            )
            self._pending_reload_name = "%d plugins" % len(items)
            self._last_install_rc = 1
            cmd = build_batch_install_cmd(items)
            self.runConsoleCmd("mizou1984 Batch Install (%d items)" % len(items), cmd, self.onInstallFinished)

    def confirmBatchRemove(self, answer):
        if not answer or not self.batch_order:
            return
        items = [self.batch_selected[k] for k in self.batch_order if k in self.batch_selected]
        self._clear_batch()
        if items:
            cmd = build_batch_remove_cmd(items)
            self.runConsoleCmd("mizou1984 Batch Uninstall (%d items)" % len(items), cmd, self.onUninstallFinished)

    def onGreen(self):
        if self.mode in ("plugins", "uninstall_list") and len(self.batch_order) > 0:
            self.executeBatchAction()
            return
        self.onOk()

    def onOk(self):
        sel = self._get_selected_pair()
        if not sel:
            return
        if self.mode == "plugins" and isinstance(sel[1], dict) and sel[1].get("_is_family"):
            self.loadPlugins(
                self.current_category,
                family_key=sel[1].get("family"),
                family_title=to_e2_str(sel[1].get("name", "")),
                preserve_batch=True,
            )
            return
        if self.mode in ("plugins", "uninstall_list") and len(self.batch_order) > 0:
            self.executeBatchAction()
            return
        if self.mode == "categories":
            if sel[1] == "__crash_doctor__":
                self.loadCrashDoctor()
            elif sel[1] == "__orphan_cleaner__":
                self.loadOrphanCleaner()
            elif sel[1] == "__system_care__":
                self.loadSystemCareMenu()
            elif sel[1] == "__web_remote__":
                self.openWebRemoteScreen()
            elif sel[1] in [h[0] for h in PANEL_HUBS]:
                self.loadHubCategories(sel[1])
            else:
                self.loadPlugins(sel[1])
        elif self.mode == "hub_categories":
            self.loadPlugins(sel[1])
        elif self.mode == "system_care":
            act = sel[1]
            if act == "web_remote":
                self.openWebRemoteScreen()
            elif act == "lcd4linux":
                self.openLcd4linuxMenu()
            elif act == "doctor":
                self.loadDoctorScan()
            elif act == "uninstall":
                self.loadUninstallMenu()
            elif act == "ram_boost":
                self.onRamBoost()
            elif act == "quick_filter":
                self.onQuickFilter()
        elif self.mode == "crash_doctor":
            diag = sel[1]
            if not diag:
                self.session.open(MessageBox, self.t("crash_none"), MessageBox.TYPE_INFO, timeout=4)
                return
            self.onCrashFixMenu(diag)
        elif self.mode == "orphan_cleaner":
            item = sel[1]
            if not item or item.get("count", 0) == 0:
                self.session.open(
                    MessageBox,
                    "This section is already clean (0 orphan items found).",
                    MessageBox.TYPE_INFO,
                    timeout=4,
                )
                return
            self.pending_cleaner_items = [item]
            self.session.openWithCallback(
                self.confirmOrphanClean,
                MessageBox,
                "Run Surgical Clean for:\n\n%s\nItems: %d  |  Space to Recover: %.2f MB\n\nProceed safely?"
                % (item["title"], item["count"], item["mb"]),
                MessageBox.TYPE_YESNO,
            )
        elif self.mode == "plugins":
            plugin = sel[1]
            if plugin.get("id") in LIVE_IMAGE_IDS:
                self.openImageBrowser(plugin)
                return
            if plugin.get("id") in INTERACTIVE_BACKUP_IDS:
                self.handleBackupAction(plugin)
                return
            if plugin.get("id") in INTERACTIVE_AUTO_PICON_IDS:
                self.openAutoPiconWizard()
                return
            free_mb = get_free_flash_mb("/", force=True)
            heavy_cats = ("skins", "picons_feeds", "bootlogos", "multiboot", "panels", "images")
            min_mb = 25 if plugin.get("category") in heavy_cats else 15
            if free_mb is not None and free_mb < float(min_mb):
                self.pending_install_plugin = plugin
                self.session.openWithCallback(
                    self.confirmLowFlashInstall,
                    MessageBox,
                    self.t("flash_low_warn") % (free_mb, min_mb, to_e2_str(plugin.get("name", plugin.get("id", "")))),
                    MessageBox.TYPE_YESNO,
                )
                return
            self._executePluginInstall(plugin)
        elif self.mode == "image_brands":
            if sel[1]:
                self.openImageBrand(sel[1])
        elif self.mode == "image_boxes":
            if sel[1]:
                self.openImageBuilds(sel[1])
        elif self.mode == "image_builds":
            if sel[1]:
                self.askImageSaveDir(sel[1])
        elif self.mode == "doctor_list":
            item = sel[1]
            if not item:
                return
            st = item.get("status", "healthy")
            if st == "healthy":
                self.session.open(
                    MessageBox,
                    "%s: %s\n\n%s" % (item["name"], self.t("d_healthy"), item.get("reason", "")),
                    MessageBox.TYPE_INFO,
                    timeout=5,
                )
                return
            self.pending_repair_item = item
            st_lbl = self.t("d_broken") if st == "broken" else self.t("d_stopped")
            self.session.openWithCallback(
                self.confirmRepairOne,
                MessageBox,
                self.t("d_confirm_one") % (item["name"], st_lbl, item.get("reason", ""), item.get("fix_summary", "")),
                MessageBox.TYPE_YESNO,
            )
        elif self.mode == "uninstall_menu":
            self.loadUninstallList(sel[1])
        elif self.mode == "uninstall_list":
            item = sel[1]
            if not item:
                return
            self.pending_remove_item = item
            kind = item.get("kind")
            if kind == "pkg":
                type_label = self.t("u_type_pkg") % ("dpkg" if IS_DREAMOS else "opkg")
            elif kind == "bin":
                type_label = self.t("u_type_bin")
            else:
                type_label = self.t("u_type_dir")
            self.session.openWithCallback(
                self.confirmRemoveItem,
                MessageBox,
                self.t("u_confirm") % (item["name"], type_label, item["target"]),
                MessageBox.TYPE_YESNO,
            )

    def confirmLowFlashInstall(self, answer):
        plugin = getattr(self, "pending_install_plugin", None)
        self.pending_install_plugin = None
        if answer and plugin:
            self._executePluginInstall(plugin)

    def _executePluginInstall(self, plugin):
        pid = plugin["id"]
        cat = plugin.get("category", "")
        register_installed_plugin(pid)
        cmd = plugin["cmd_dpkg"] if IS_DREAMOS else plugin["cmd_opkg"]
        stripped_cmd = cmd.strip()
        if stripped_cmd.startswith("wget ") or stripped_cmd.startswith("curl ") or stripped_cmd.startswith("rm -rf "):
            full_cmd = cmd
        else:
            prefix = "(apt-get update >/dev/null 2>&1 || true); " if IS_DREAMOS else "(opkg update >/dev/null 2>&1 || true); "
            full_cmd = prefix + cmd
        self._pending_needs_gui_restart = bool(plugin.get("restart", False)) or (
            cat in ("panels", "skins", "plugins_hub", "iptv", "sports_media", "epg_subtitles", "system_tools")
            and pid not in INTERACTIVE_AUTO_PICON_IDS
        )
        self._pending_reload_name = to_e2_str(plugin["name"])
        self._last_install_rc = 1
        self.runConsoleCmd("mizou1984 Store — Installing %s" % to_e2_str(plugin["name"]), full_cmd, self.onInstallFinished)

    def onInstallFinished(self, retval=0):
        self._last_install_rc = int(retval or 0)
        if self._last_install_rc == 0 and e2_plugins is not None and resolveFilename is not None and SCOPE_PLUGINS is not None:
            try:
                e2_plugins.readPluginList(resolveFilename(SCOPE_PLUGINS))
            except Exception:
                pass
        self.refreshHeaderInfo(force_stats=True)

    def onBack(self):
        if self.mode == "image_builds":
            if self.image_has_brands and self.current_image_id == "image-pure2":
                self.openImageBrowser({"id": self.current_image_id, "name": self.current_image_title})
            elif self.image_has_brands and self.current_image_brand:
                self.openImageBrand(self.current_image_brand)
            else:
                self.openImageBrowser({"id": self.current_image_id, "name": self.current_image_title})
        elif self.mode == "image_boxes":
            if self.image_has_brands:
                self.openImageBrowser({"id": self.current_image_id, "name": self.current_image_title})
            else:
                self.loadPlugins(self.current_category)
        elif self.mode == "image_brands":
            self.loadPlugins(self.current_category)
        elif self.mode == "plugins":
            if getattr(self, "current_family", None):
                self.loadPlugins(self.current_category, family_key=None, preserve_batch=True)
            elif self.current_hub:
                self.loadHubCategories(self.current_hub)
            else:
                self.loadCategories()
        elif self.mode in ("hub_categories", "system_care", "crash_doctor", "orphan_cleaner"):
            self.loadCategories()
        elif self.mode in ("uninstall_menu", "doctor_list"):
            self.loadSystemCareMenu()
        elif self.mode == "uninstall_list":
            self.loadUninstallMenu()
        else:
            self.close()

    def onAutoUpdateAll(self):
        if self.mode == "crash_doctor":
            self.loadCrashDoctor()
            return
        if self.mode == "orphan_cleaner":
            non_empty = [it for it in self.cleaner_items if it.get("count", 0) > 0]
            if not non_empty:
                self.session.open(
                    MessageBox,
                    "Your internal Flash is already spotless! 0 orphan items found.",
                    MessageBox.TYPE_INFO,
                    timeout=4,
                )
                return
            tot_mb = sum([it.get("mb", 0.0) for it in non_empty])
            tot_cnt = sum([it.get("count", 0) for it in non_empty])
            self.pending_cleaner_items = non_empty
            self.session.openWithCallback(
                self.confirmOrphanClean,
                MessageBox,
                "Run FULL Surgical Flash Sweep across ALL %d categories?\n\nTotal Items: %d\nReclaimable Flash Space: %.2f MB\n\nArabic/English/French locales, active lamedb picons & installed plugins remain 100%% protected."
                % (len(non_empty), tot_cnt, tot_mb),
                MessageBox.TYPE_YESNO,
            )
            return
        if self.mode == "doctor_list":
            issues = [x for x in self.doctor_items if x.get("status") != "healthy"]
            if not issues:
                self.session.open(
                    MessageBox,
                    self.t("d_all_ok") % len(self.doctor_items),
                    MessageBox.TYPE_INFO,
                    timeout=5,
                )
                return
            n_broken = len([x for x in issues if x.get("status") == "broken"])
            n_stopped = len([x for x in issues if x.get("status") == "stopped"])
            self.session.openWithCallback(
                self.confirmRepairAll,
                MessageBox,
                self.t("d_confirm_all") % (len(issues), n_broken, n_stopped),
                MessageBox.TYPE_YESNO,
            )
            return
        if os.path.exists(AUTO_UPDATER_BIN):
            self.runConsoleCmd("mizou1984 Auto-Updater — Syncing Store & Official Sources", "sh %s" % AUTO_UPDATER_BIN, self.onInstallFinished)
        else:
            self.onSystemUpgrade()


def _reopen_callback(session, result=None):
    if result == "reopen":
        session.openWithCallback(lambda res=None: _reopen_callback(session, res), Mizou1984StoreScreen)


def main(session, **kwargs):
    session.openWithCallback(lambda res=None: _reopen_callback(session, res), Mizou1984StoreScreen)


def Plugins(**kwargs):
    return [
        PluginDescriptor(
            name="mizou1984 E2 Store",
            description="Exclusive Enigma2 Store, Uninstaller & Auto-Updater by mizou1984",
            where=[PluginDescriptor.WHERE_PLUGINMENU, PluginDescriptor.WHERE_EXTENSIONSMENU],
            icon="plugin.png",
            fnc=main,
        )
    ]

EOF_MIZOU1984_PY

cat << 'EOF_MIZOU1984_UPDATER' > "$PLUGIN_DIR/auto_updater.sh"
#!/bin/sh
# ==============================================================================
# mizou1984 Exclusive E2 Store — Autonomous Background Auto-Updater (v6.4.0)
# Silent Store Self-Update + Direct Official Developer Plugin Updates
# ==============================================================================

STATE_DIR="/etc/mizou1984_store"
INSTALLED_FILE="$STATE_DIR/installed.list"
SHA_DB="$STATE_DIR/upstream_sha.db"
STORE_VER_FILE="$STATE_DIR/store_version.txt"
LOG_FILE="/tmp/mizou1984_autoupdate.log"

mkdir -p "$STATE_DIR"
touch "$INSTALLED_FILE" "$SHA_DB"

log() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] [mizou1984] $1" | tee -a "$LOG_FILE"
}

if [ -f /var/lib/dpkg/status ]; then
  PKG_MGR="dpkg"
else
  PKG_MGR="opkg"
fi

# Silent background Store self-update (no account info shown on TV)
CB_TS=$(date +%s 2>/dev/null || echo 1)
LOCAL_STORE_VER=$(cat "$STORE_VER_FILE" 2>/dev/null | tr -d '\r\n ')
REMOTE_STORE_VER=$(wget -q --no-check-certificate -O - "https://raw.githubusercontent.com/mizouh1984/E2Store/main/version.txt?t=$CB_TS" 2>/dev/null | tr -d '\r\n ')
if [ -z "$REMOTE_STORE_VER" ] && command -v curl >/dev/null 2>&1; then
  REMOTE_STORE_VER=$(curl -fsSLk "https://raw.githubusercontent.com/mizouh1984/E2Store/main/version.txt?t=$CB_TS" 2>/dev/null | tr -d '\r\n ')
fi

if [ -n "$REMOTE_STORE_VER" ] && [ "$REMOTE_STORE_VER" != "$LOCAL_STORE_VER" ]; then
  log "New mizou1984 Store update available ($LOCAL_STORE_VER -> $REMOTE_STORE_VER). Updating silently..."
  rm -f /tmp/mizou1984_selfupdate.sh /tmp/mizou1984_selfupdate.clean
  if command -v curl >/dev/null 2>&1; then
    curl -fsSLk -H "Cache-Control: no-cache" "https://raw.githubusercontent.com/mizouh1984/E2Store/main/installer.sh?t=$CB_TS" -o /tmp/mizou1984_selfupdate.sh 2>/dev/null
  fi
  if [ ! -s /tmp/mizou1984_selfupdate.sh ]; then
    wget -q --no-check-certificate "https://raw.githubusercontent.com/mizouh1984/E2Store/main/installer.sh?t=$CB_TS" -O /tmp/mizou1984_selfupdate.sh 2>/dev/null
  fi
  if [ -s /tmp/mizou1984_selfupdate.sh ]; then
    tr -d '\015' < /tmp/mizou1984_selfupdate.sh > /tmp/mizou1984_selfupdate.clean 2>/dev/null && mv -f /tmp/mizou1984_selfupdate.clean /tmp/mizou1984_selfupdate.sh
    DL_VER=$(awk -F'"' '/^PLUGIN_VERSION = /{print $2; exit}' /tmp/mizou1984_selfupdate.sh 2>/dev/null)
    if [ -n "$DL_VER" ] && [ "$DL_VER" = "$REMOTE_STORE_VER" ] && grep -q 'EOF_MIZOU1984_UPDATER' /tmp/mizou1984_selfupdate.sh 2>/dev/null; then
      chmod +x /tmp/mizou1984_selfupdate.sh
      /bin/sh /tmp/mizou1984_selfupdate.sh --no-restart >> "$LOG_FILE" 2>&1
      rm -f /tmp/mizou1984_selfupdate.sh
      log "mizou1984 Store updated silently to v$REMOTE_STORE_VER."
    else
      log "installer.sh version ($DL_VER) != version.txt ($REMOTE_STORE_VER); trying direct plugin.py fallback..."
      rm -f /tmp/mizou1984_plugin_new.py
      (curl -fsSLk -H "Cache-Control: no-cache" "https://raw.githubusercontent.com/mizouh1984/E2Store/main/plugin.py?t=$CB_TS" -o /tmp/mizou1984_plugin_new.py 2>/dev/null || wget -q --no-check-certificate "https://raw.githubusercontent.com/mizouh1984/E2Store/main/plugin.py?t=$CB_TS" -O /tmp/mizou1984_plugin_new.py 2>/dev/null)
      if [ -s /tmp/mizou1984_plugin_new.py ] && grep -q 'Mizou1984StoreScreen' /tmp/mizou1984_plugin_new.py 2>/dev/null; then
        tr -d '\015' < /tmp/mizou1984_plugin_new.py > /usr/lib/enigma2/python/Plugins/Extensions/Mizou1984Store/plugin.py
        rm -rf /usr/lib/enigma2/python/Plugins/Extensions/Mizou1984Store/__pycache__ /usr/lib/enigma2/python/Plugins/Extensions/Mizou1984Store/*.pyc /usr/lib/enigma2/python/Plugins/Extensions/Mizou1984Store/*.pyo
        echo "$REMOTE_STORE_VER" > "$STORE_VER_FILE"
        log "Updated plugin.py directly to v$REMOTE_STORE_VER."
      fi
      rm -f /tmp/mizou1984_selfupdate.sh /tmp/mizou1984_plugin_new.py
    fi
  fi
fi

log "Checking official developer sources for installed plugins (mode: $PKG_MGR)..."

UPDATED_ANY=0

while IFS= read -r PLUGIN_ID || [ -n "$PLUGIN_ID" ]; do
  [ -z "$PLUGIN_ID" ] && continue

  API_URL=""
  CMD_OPKG=""
  CMD_DPKG=""
  PLUGIN_NAME="$PLUGIN_ID"

  case "$PLUGIN_ID" in
    "ajpanel")
      API_URL="https://api.github.com/repos/AMAJamry/AJPanel/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/ajpanel/ajpanel.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/ajpanel/ajpanel.sh -O - | /bin/sh'
      PLUGIN_NAME="AJPanel"
      ;;
    "linuxsat-panel")
      API_URL="https://api.github.com/repos/Belfagor2005/LinuxsatPanel/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/linuxsat-panel/linuxsat-panel.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/linuxsat-panel/linuxsat-panel.sh -O - | /bin/sh'
      PLUGIN_NAME="Linuxsat-Panel"
      ;;
    "dreamsat-panel")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/emilpanel/emilpanel.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/emilpanel/emilpanel.sh -O - | /bin/sh'
      PLUGIN_NAME="DreamSat Panel"
      ;;
    "levi45-panel")
      API_URL="https://api.github.com/repos/levi-45/Addon/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/levi-45/Addon/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/levi-45/Addon/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Levi45 Addons Panel"
      ;;
    "ciefp-panel")
      API_URL="https://api.github.com/repos/ciefp/CiefpPlugins/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpPlugins/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpPlugins/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Ciefp Panel (CIFP)"
      ;;
    "aio-panel")
      API_URL=""
      CMD_OPKG='rm -f /tmp/panelaio.ipk && (wget --no-check-certificate -q -O /tmp/panelaio.ipk https://github.com/OliOli2013/PanelAIO-Plugin/releases/download/18.2.1/enigma2-plugin-extensions-panelaio_18.2.1_all.ipk || curl -fsSLk -o /tmp/panelaio.ipk https://github.com/OliOli2013/PanelAIO-Plugin/releases/download/18.2.1/enigma2-plugin-extensions-panelaio_18.2.1_all.ipk || wget --no-check-certificate -q -O /tmp/panelaio.ipk https://raw.githubusercontent.com/OliOli2013/PanelAIO-Plugin/main/release/enigma2-plugin-extensions-panelaio_18.2.1_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/panelaio.ipk && rm -f /tmp/panelaio.ipk'
      CMD_DPKG='rm -f /tmp/panelaio.deb && (wget --no-check-certificate -q -O /tmp/panelaio.deb https://github.com/OliOli2013/PanelAIO-Plugin/releases/download/18.2.1/enigma2-plugin-extensions-panelaio_18.2.1_all.deb || curl -fsSLk -o /tmp/panelaio.deb https://github.com/OliOli2013/PanelAIO-Plugin/releases/download/18.2.1/enigma2-plugin-extensions-panelaio_18.2.1_all.deb || wget --no-check-certificate -q -O /tmp/panelaio.deb https://raw.githubusercontent.com/OliOli2013/PanelAIO-Plugin/main/release/enigma2-plugin-extensions-panelaio_18.2.1_all.deb) && dpkg -i --force-overwrite /tmp/panelaio.deb && apt-get -f install -y && rm -f /tmp/panelaio.deb'
      PLUGIN_NAME="AIO Panel v18.2.1 (All-In-One)"
      ;;
    "enigma-play")
      API_URL="https://api.github.com/repos/Ahmadarjan1/EnigmaPlay-Repo/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/install.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/install.sh -O - | /bin/sh'
      PLUGIN_NAME="EnigmaPlay"
      ;;
    "tunisiasat-panel")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/pluginspanel/pluginspanel.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/pluginspanel/pluginspanel.sh -O - | /bin/sh'
      PLUGIN_NAME="TunisiaSat Panel (TSpanel)"
      ;;
    "satvenus-panel")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/satvenuspanel/satvenuspanel.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/satvenuspanel/satvenuspanel.sh -O - | /bin/sh'
      PLUGIN_NAME="SatVenus Panel"
      ;;
    "eliesat-panel")
      API_URL="https://api.github.com/repos/eliesat/eliesatpanel/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/eliesatpanel/-/raw/main/eliesatpanel.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/eliesatpanel/-/raw/main/eliesatpanel.sh -O - | /bin/sh'
      PLUGIN_NAME="ElieSat Panel"
      ;;
    "alayer-plugin")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/alajre/alajre.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/alajre/alajre.sh -O - | /bin/sh'
      PLUGIN_NAME="Alayer (Alaire)"
      ;;
    "ansite-plugin")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/ansite/ansite.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/ansite/ansite.sh -O - | /bin/sh'
      PLUGIN_NAME="Ansite"
      ;;
    "athantimes")
      API_URL="https://api.github.com/repos/fairbird/AthanTimes/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/AthanTimes/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/AthanTimes/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="AthanTimes"
      ;;
    "bitrate-viewer")
      API_URL=""
      CMD_OPKG='opkg install enigma2-plugin-extensions-bitrate || opkg install enigma2-plugin-extensions-bitrateviewer'
      CMD_DPKG='apt-get install -y enigma2-plugin-extensions-bitrateviewer'
      PLUGIN_NAME="BitrateViewer"
      ;;
    "bootlogo-swapper")
      API_URL="https://api.github.com/repos/eliesat/eliesatpanel/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/bootlogoswapper/bootlogoswapper-eliesat-special-edition.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/bootlogoswapper/bootlogoswapper-eliesat-special-edition.sh -O - | /bin/sh'
      PLUGIN_NAME="BootLogoSwapper"
      ;;
    "epg-translator")
      API_URL="https://api.github.com/repos/eliesat/eliesatpanel/commits?per_page=1"
      CMD_OPKG='opkg install enigma2-plugin-extensions-epgtranslator || opkg install enigma2-plugin-extensions-translator'
      CMD_DPKG='apt-get install -y enigma2-plugin-extensions-epgtranslator'
      PLUGIN_NAME="EPGTranslator"
      ;;
    "ipaudio-plus")
      API_URL="https://api.github.com/repos/ziko-ZR1/IPAudio/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/ipaudiopro/ipaudiopro.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/ipaudiopro/ipaudiopro.sh -O - | /bin/sh'
      PLUGIN_NAME="IPAudio Pro (ElieSat Multi-Arch)"
      ;;
    "xtraevent")
      API_URL="https://api.github.com/repos/digiteng/xtra/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-4.2.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-4.2.sh -O - | /bin/sh'
      PLUGIN_NAME="XtraEvent v4.2 (Classic Py2/Py3)"
      ;;
    "quran-karim")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/quran-karim/quran-karim.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/quran-karim/quran-karim.sh -O - | /bin/sh'
      PLUGIN_NAME="Quran Karim (القرآن الكريم)"
      ;;
    "historyzap-selector")
      API_URL=""
      CMD_OPKG='opkg install enigma2-plugin-extensions-historyzapselector'
      CMD_DPKG='apt-get install -y enigma2-plugin-extensions-historyzapselector'
      PLUGIN_NAME="HistoryZap Selector"
      ;;
    "dream-explorer")
      API_URL=""
      CMD_OPKG='opkg install enigma2-plugin-extensions-dreamexplorer'
      CMD_DPKG='apt-get install -y enigma2-plugin-extensions-dreamexplorer'
      PLUGIN_NAME="DreamExplorer"
      ;;
    "permanent-clock")
      API_URL=""
      CMD_OPKG='opkg install enigma2-plugin-extensions-permanentclock'
      CMD_DPKG='apt-get install -y enigma2-plugin-extensions-permanentclock'
      PLUGIN_NAME="PermanentClock"
      ;;
    "autobouquets-maker")
      API_URL=""
      CMD_OPKG='opkg install enigma2-plugin-systemplugins-autobouquetsmaker'
      CMD_DPKG='apt-get install -y enigma2-plugin-systemplugins-autobouquetsmaker'
      PLUGIN_NAME="AutoBouquetsMaker"
      ;;
    "tmdb-info")
      API_URL=""
      CMD_OPKG='opkg install enigma2-plugin-extensions-tmdb'
      CMD_DPKG='apt-get install -y enigma2-plugin-extensions-tmdb'
      PLUGIN_NAME="TMDB Movie Info"
      ;;
    "fury-biss")
      API_URL="https://api.github.com/repos/islam-2412/FuryBiss/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/FuryBiss/refs/heads/main/fury/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/FuryBiss/refs/heads/main/fury/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="FuryBiss (Auto Feed BISS)"
      ;;
    "ai-fury")
      API_URL="https://api.github.com/repos/islam-2412/IPKS/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="AIFury (AI EPG Translator & Tools)"
      ;;
    "fury-posterx")
      API_URL="https://api.github.com/repos/islam-2412/IPKS/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="FuryPosterX"
      ;;
    "fury-setup-plugin")
      API_URL="https://api.github.com/repos/islam-2412/IPKS/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Fury-FHD Setup & Control"
      ;;
    "oscam-emu-mohamed")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/oscam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/oscam.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam-Emu Universal"
      ;;
    "ncam-emu-mohamed")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ncam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ncam.sh -O - | /bin/sh'
      PLUGIN_NAME="NCam-Emu Universal"
      ;;
    "levi45-multicam")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam.sh -O - | /bin/sh'
      PLUGIN_NAME="Levi45 Multicam Manager"
      ;;
    "keyadder")
      API_URL="https://api.github.com/repos/fairbird/KeyAdder/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/KeyAdder/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/KeyAdder/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="KeyAdder"
      ;;
    "oscam-icam")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/kite888/oscamicamall-kite888.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/kite888/oscamicamall-kite888.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam-ICam (Sky DE/IT/UK)"
      ;;
    "oscam-smod")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/audi06_19/oscam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/audi06_19/oscam.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam-Smod Universal"
      ;;
    "oscam-samur")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/samur/oscam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/samur/oscam.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam Samur Edition"
      ;;
    "ncam-icam")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ncam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ncam.sh -O - | /bin/sh'
      PLUGIN_NAME="NCam-ICam Universal"
      ;;
    "ncam-fairbird")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/raed/ncam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/raed/ncam.sh -O - | /bin/sh'
      PLUGIN_NAME="NCam Fairbird (Raed Edition)"
      ;;
    "gosat-gcam")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/gosatplus.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/gosatplus.sh -O - | /bin/sh'
      PLUGIN_NAME="Gosat / GCam Universal (القوسات)"
      ;;
    "powercam")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/powercam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/powercam.sh -O - | /bin/sh'
      PLUGIN_NAME="PowerCam Universal (MOHAMED_OS / ElieSat)"
      ;;
    "cccam-universal")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/cccam/cccam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/cccam/cccam.sh -O - | /bin/sh'
      PLUGIN_NAME="CCcam 2.3.9-r6 Official (ARM / AArch64 / MIPS)"
      ;;
    "cccam-232-levi45")
      API_URL=""
      CMD_OPKG='rm -f /tmp/cccam-levi45.ipk && (wget --no-check-certificate -q -O /tmp/cccam-levi45.ipk https://gitlab.com/eliesat/softcams/-/raw/main/levi/enigma2-plugin-softcams-cccam-levi45_232_all.ipk || curl -fsSLk -o /tmp/cccam-levi45.ipk https://gitlab.com/eliesat/softcams/-/raw/main/levi/enigma2-plugin-softcams-cccam-levi45_232_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/cccam-levi45.ipk && rm -f /tmp/cccam-levi45.ipk'
      CMD_DPKG='rm -f /tmp/cccam-levi45.ipk && (wget --no-check-certificate -q -O /tmp/cccam-levi45.ipk https://gitlab.com/eliesat/softcams/-/raw/main/levi/enigma2-plugin-softcams-cccam-levi45_232_all.ipk || curl -fsSLk -o /tmp/cccam-levi45.ipk https://gitlab.com/eliesat/softcams/-/raw/main/levi/enigma2-plugin-softcams-cccam-levi45_232_all.ipk) && dpkg -i --force-overwrite /tmp/cccam-levi45.ipk 2>/dev/null || true; rm -f /tmp/cccam-levi45.ipk'
      PLUGIN_NAME="CCcam 2.3.2 Classic (Levi45 Edition)"
      ;;
    "cccam-raed-multi")
      API_URL=""
      CMD_OPKG='rm -rf /tmp/cccam_all.tar.gz /tmp/cccam_ext && (wget --no-check-certificate -q -O /tmp/cccam_all.tar.gz https://raw.githubusercontent.com/emilnabil/download-plugins/main/cccam_all.tar.gz || curl -fsSLk -o /tmp/cccam_all.tar.gz https://raw.githubusercontent.com/emilnabil/download-plugins/main/cccam_all.tar.gz) && tar -xzf /tmp/cccam_all.tar.gz -C / && rm -f /tmp/cccam_all.tar.gz && echo "[mizou1984] CCcam Multi-Image Pack installed!"'
      CMD_DPKG='rm -rf /tmp/cccam_all.tar.gz /tmp/cccam_ext && (wget --no-check-certificate -q -O /tmp/cccam_all.tar.gz https://raw.githubusercontent.com/emilnabil/download-plugins/main/cccam_all.tar.gz || curl -fsSLk -o /tmp/cccam_all.tar.gz https://raw.githubusercontent.com/emilnabil/download-plugins/main/cccam_all.tar.gz) && tar -xzf /tmp/cccam_all.tar.gz -C / && rm -f /tmp/cccam_all.tar.gz && echo "[mizou1984] CCcam Multi-Image Pack installed!"'
      PLUGIN_NAME="CCcam 2.3.9 Multi-Image Pack (RAED — OpenSPA / Merlin / GP / VTi / ATV)"
      ;;
    "oscam-levi-11950")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam-Emu 11950-r803 (Levi45 Universal)"
      ;;
    "oscam-levi-11887")
      API_URL=""
      CMD_OPKG='rm -f /tmp/oscam-11887.ipk && (wget --no-check-certificate -q -O /tmp/oscam-11887.ipk https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam-11887-emu-803.ipk || curl -fsSLk -o /tmp/oscam-11887.ipk https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam-11887-emu-803.ipk) && opkg install --force-overwrite --force-reinstall /tmp/oscam-11887.ipk && rm -f /tmp/oscam-11887.ipk'
      CMD_DPKG='rm -f /tmp/oscam-11887.deb && (wget --no-check-certificate -q -O /tmp/oscam-11887.deb https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam-11887-emu-803.deb || curl -fsSLk -o /tmp/oscam-11887.deb https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam-11887-emu-803.deb) && dpkg -i --force-overwrite /tmp/oscam-11887.deb && apt-get -f install -y && rm -f /tmp/oscam-11887.deb'
      PLUGIN_NAME="OSCam-Emu 11887-r803 (Levi45)"
      ;;
    "oscam-youchie-11886")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/youchie/oscam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/youchie/oscam.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam-Emu 11886-r803 (Youchie Edition)"
      ;;
    "oscam-icam-11886")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/kite888/oscamicamnew-kite888.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/kite888/oscamicamnew-kite888.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam-ICam New 11886 (Kite888)"
      ;;
    "oscam-icam-11838")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/kite888/oscamicamnew-11838.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/kite888/oscamicamnew-11838.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam-ICam 11838 Classic (Kite888)"
      ;;
    "oscam-audi06-11833")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/audi06_19/oscam-11833.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/audi06_19/oscam-11833.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam-Smod 11833-r802 (Audi06_19)"
      ;;
    "oscam-levi-11827")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam-11827.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/levi/oscam-11827.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam-Emu 11827-r802 (Levi45)"
      ;;
    "oscam-linuxsat25-11725")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/linuxsat25/oscam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/linuxsat25/oscam.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam 11725-r798 Classic (Linuxsat25)"
      ;;
    "oscam-audi06-11578")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/audi06_19/oscam-11578.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/audi06_19/oscam-11578.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam 11578-r798 Legacy (Py2 / OE2.0)"
      ;;
    "revcam")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/supcam-oscam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/supcam-oscam.sh -O - | /bin/sh'
      PLUGIN_NAME="RevCam V2 Universal (الراف كام)"
      ;;
    "ultracam")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ultracam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ultracam.sh -O - | /bin/sh'
      PLUGIN_NAME="UltraCam Universal (MOHAMED_OS / ElieSat)"
      ;;
    "xstreamity")
      API_URL="https://api.github.com/repos/kiddac/XStreamity/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xstreamity/xstreamity.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xstreamity/xstreamity.sh -O - | /bin/sh'
      PLUGIN_NAME="XStreamity"
      ;;
    "xklass")
      API_URL="https://api.github.com/repos/kiddac/XKlass/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xklass/xklass.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xklass/xklass.sh -O - | /bin/sh'
      PLUGIN_NAME="XKlass"
      ;;
    "bouquetmakerxtream")
      API_URL="https://api.github.com/repos/kiddac/BouquetMakerXtream/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/bouquetmakerxtream/bouquetmakerxtream.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/bouquetmakerxtream/bouquetmakerxtream.sh -O - | /bin/sh'
      PLUGIN_NAME="BouquetMakerXtream"
      ;;
    "multistalker-pro")
      API_URL="https://api.github.com/repos/ziko-ZR1/Multi-StalkerPro/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/multistalker-pro/multistalkerpro.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/multistalker-pro/multistalkerpro.sh -O - | /bin/sh'
      PLUGIN_NAME="MultiStalker Pro"
      ;;
    "e2m3u2bouquet")
      API_URL="https://api.github.com/repos/pepsik-kiev/e2m3u2bouquet/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/e2m3u2bouquet/e2m3u2bouquet.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/e2m3u2bouquet/e2m3u2bouquet.sh -O - | /bin/sh'
      PLUGIN_NAME="E2m3u2bouquet (Dorik Mod)"
      ;;
    "vavoo-live")
      API_URL="https://api.github.com/repos/Belfagor2005/vavoo/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Belfagor2005/vavoo/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Belfagor2005/vavoo/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Vavoo Stream Live"
      ;;
    "footonsat")
      API_URL="https://api.github.com/repos/ziko-ZR1/FootOnsat/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ziko-ZR1/FootOnsat/main/Download/install.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ziko-ZR1/FootOnsat/main/Download/install.sh -O - | /bin/sh'
      PLUGIN_NAME="FootOnsat"
      ;;
    "e2iplayer")
      API_URL="https://gitlab.com/api/v4/projects/zadmario%2Fe2iplayer/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/e2iplayer/e2iplayer-main.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/e2iplayer/e2iplayer-main.sh -O - | /bin/sh'
      PLUGIN_NAME="E2iPlayer (ElieSat Main Edition)"
      ;;
    "youtube-e2")
      API_URL="https://api.github.com/repos/Taapat/enigma2-plugin-youtube/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/youtube/youtube.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/youtube/youtube.sh -O - | /bin/sh'
      PLUGIN_NAME="YouTube-E2 (Taapat Mod)"
      ;;
    "subssupport")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/subssupport/subssupport.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/subssupport/subssupport.sh -O - | /bin/sh'
      PLUGIN_NAME="Subssupport (MOHAMED_OS Mod)"
      ;;
    "rytec-epg-sources")
      API_URL=""
      CMD_OPKG='opkg install enigma2-plugin-extensions-epgimport-rytec'
      CMD_DPKG='apt-get install -y enigma2-plugin-extensions-epgimport-rytec'
      PLUGIN_NAME="Rytec EPG Sources Pack"
      ;;
    "epgimport-dorik")
      API_URL="https://api.github.com/repos/pepsik-kiev/EPGImport/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/epgimport-mod-dorik1972/epgimport-mod-dorik1972.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/epgimport-mod-dorik1972/epgimport-mod-dorik1972.sh -O - | /bin/sh'
      PLUGIN_NAME="EPGImport (Dorik1972 Mod)"
      ;;
    "epg-grabber-ziko")
      API_URL="https://api.github.com/repos/ziko-ZR1/Epg-plugin/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ziko-ZR1/Epg-plugin/master/Download/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ziko-ZR1/Epg-plugin/master/Download/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="EPG Grabber"
      ;;
    "arabicsavior")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/ArabicSavior/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/ArabicSavior/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="ArabicSavior"
      ;;
    "aglare-fhd")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/aglare-fhd/aglare-fhd.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/aglare-fhd/aglare-fhd.sh -O - | /bin/sh'
      PLUGIN_NAME="Aglare-FHD Skin"
      ;;
    "nitroadvance-fhd")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/nitro/nitro-fhd.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/nitro/nitro-fhd.sh -O - | /bin/sh'
      PLUGIN_NAME="NitroAdvance FHD"
      ;;
    "slyk-1080-r19")
      API_URL="https://api.github.com/repos/kiddac/Slyk_1080_R19/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/slyk-q-1080/slyk-q-1080.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/slyk-q-1080/slyk-q-1080.sh -O - | /bin/sh'
      PLUGIN_NAME="Slyk 1080 R19"
      ;;
    "fullhdline")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/fullhdglass17/fullhdglass17.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/fullhdglass17/fullhdglass17.sh -O - | /bin/sh'
      PLUGIN_NAME="FullHDLine Skin"
      ;;
    "slyk-q-1080")
      API_URL="https://api.github.com/repos/kiddac/Slyk_Q_1080/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/slyk-q-1080/slyk-q-1080.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/slyk-q-1080/slyk-q-1080.sh -O - | /bin/sh'
      PLUGIN_NAME="Slyk Q 1080 (SkyQ)"
      ;;
    "slyk-onyx-1080")
      API_URL="https://api.github.com/repos/kiddac/Slyk_Onyx_1080/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://github.com/kiddac/Slyk_Onyx_1080/archive/refs/heads/master.tar.gz -O /tmp/slyk_onyx.tar.gz && tar -xzf /tmp/slyk_onyx.tar.gz -C /tmp && cp -rf /tmp/Slyk_Onyx_1080-master/Slyk_Onyx_1080/usr/* /usr/ && rm -rf /tmp/slyk_onyx.tar.gz /tmp/Slyk_Onyx_1080-master'
      CMD_DPKG='wget -q "--no-check-certificate" https://github.com/kiddac/Slyk_Onyx_1080/archive/refs/heads/master.tar.gz -O /tmp/slyk_onyx.tar.gz && tar -xzf /tmp/slyk_onyx.tar.gz -C /tmp && cp -rf /tmp/Slyk_Onyx_1080-master/Slyk_Onyx_1080/usr/* /usr/ && rm -rf /tmp/slyk_onyx.tar.gz /tmp/Slyk_Onyx_1080-master'
      PLUGIN_NAME="Slyk Onyx 1080"
      ;;
    "glamour-aura-fhd")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/xdreamy/xdreamy.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/xdreamy/xdreamy.sh -O - | /bin/sh'
      PLUGIN_NAME="Glamour Aura FHD"
      ;;
    "odreamy-fhd")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/odreamy/odreamy.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/odreamy/odreamy.sh -O - | /bin/sh'
      PLUGIN_NAME="oDreamy-FHD Skin"
      ;;
    "youchie-pli-fhd")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/youchie-pli-fhd/youchie-pli-fhd.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/youchie-pli-fhd/youchie-pli-fhd.sh -O - | /bin/sh'
      PLUGIN_NAME="Youchie-PLI-FHD Skin"
      ;;
    "blackharmony-fhd")
      API_URL="https://api.github.com/repos/j00zek/BlackHarmony/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/black-neon/black-neon.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/black-neon/black-neon.sh -O - | /bin/sh'
      PLUGIN_NAME="BlackHarmony FHD"
      ;;
    "mymetrix-fhd")
      API_URL=""
      CMD_OPKG='opkg update && opkg install enigma2-plugin-skins-metrixhd'
      CMD_DPKG='apt-get update && apt-get install -y enigma2-plugin-skins-metrixhd'
      PLUGIN_NAME="MyMetrixFHD / MetrixHD Mod"
      ;;
    "pd1loi-fhd")
      API_URL=""
      CMD_OPKG='opkg update && opkg install enigma2-plugin-skins-pd1loi-hd-night'
      CMD_DPKG='apt-get update && apt-get install -y enigma2-plugin-skins-pd1loi-hd-night'
      PLUGIN_NAME="PD1LOI-FullHD Skin"
      ;;
    "fury-fhd-skin")
      API_URL="https://api.github.com/repos/islam-2412/IPKS/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/IPKS/refs/heads/main/fury/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Fury-FHD Skin (Official)"
      ;;
    "wireguard-vpn")
      API_URL="https://api.github.com/repos/m4dhouse/WireGuard/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/wireguard-vpn/wireguard-vpn.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/wireguard-vpn/wireguard-vpn.sh -O - | /bin/sh'
      PLUGIN_NAME="WireGuard VPN"
      ;;
    "raedquicksignal")
      API_URL="https://api.github.com/repos/fairbird/RaedQuickSignal/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/RaedQuickSignal/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/RaedQuickSignal/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="RaedQuickSignal"
      ;;
    "serviceapp")
      API_URL="https://api.github.com/repos/mx3L/serviceapp/commits?per_page=1"
      CMD_OPKG='opkg update && opkg install enigma2-plugin-systemplugins-serviceapp exteplayer3 gstplayer'
      CMD_DPKG='apt-get update && apt-get install -y enigma2-plugin-systemplugins-serviceapp exteplayer3'
      PLUGIN_NAME="ServiceApp (Exteplayer3 / Gstplayer)"
      ;;
    "backupsuite")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/backupsuite/backupsuite.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/backupsuite/backupsuite.sh -O - | /bin/sh'
      PLUGIN_NAME="BackupSuite (Full Image Backup)"
      ;;
    "foreca-weather")
      API_URL="https://api.github.com/repos/Belfagor2005/Foreca/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/foreca/foreca.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/foreca/foreca.sh -O - | /bin/sh'
      PLUGIN_NAME="Foreca Weather"
      ;;
    "cacheflush")
      API_URL=""
      CMD_OPKG='opkg update && opkg install enigma2-plugin-extensions-cacheflush'
      CMD_DPKG='apt-get update && apt-get install -y enigma2-plugin-extensions-cacheflush'
      PLUGIN_NAME="CacheFlush"
      ;;
    "skyblue-auto-picons")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Open SkyBlue Auto-Picon Studio directly inside Picons or Skins section on your receiver!"'
      CMD_DPKG='echo "[mizou1984] Open SkyBlue Auto-Picon Studio directly inside Picons or Skins section on your receiver!"'
      PLUGIN_NAME="SkyBlue Smart Auto-Picon Studio (By Receiver Satellites)"
      ;;
    "chocholousek-picons")
      API_URL="https://api.github.com/repos/s3n0/e2plugins/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://github.com/s3n0/e2plugins/raw/master/ChocholousekPicons/online-setup -O - | bash -s install'
      CMD_DPKG='wget -q "--no-check-certificate" https://github.com/s3n0/e2plugins/raw/master/ChocholousekPicons/online-setup -O - | bash -s install'
      PLUGIN_NAME="Chocholousek Picons"
      ;;
    "mohamed-os-feed")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Enigma2_Store/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/scripts/-/raw/main/feed/eliesat-feed.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/scripts/-/raw/main/feed/eliesat-feed.sh -O - | /bin/sh'
      PLUGIN_NAME="MOHAMED_OS Universal Feed"
      ;;
    "subsupport-hub")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/subssupport/subssupport.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/subssupport/subssupport.sh -O - | /bin/sh'
      PLUGIN_NAME="SubSupport"
      ;;
    "subsupport-pro")
      API_URL="https://api.github.com/repos/popking159/SubsSupportPro/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/popking159/SubsSupportPro/main/myinstaller.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/popking159/SubsSupportPro/main/myinstaller.sh -O - | /bin/sh'
      PLUGIN_NAME="SubSupport Pro"
      ;;
    "ai-subtitle")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/aisubtitles/aisubtitles.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/aisubtitles/aisubtitles.sh -O - | /bin/sh'
      PLUGIN_NAME="AI Subtitle (AISubtitles)"
      ;;
    "translate-ai")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/translateai/translateai.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/translateai/translateai.sh -O - | /bin/sh'
      PLUGIN_NAME="Translate AI"
      ;;
    "mawaqit")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/mawaqit/mawaqit.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/mawaqit/mawaqit.sh -O - | /bin/sh'
      PLUGIN_NAME="Mawaqit (بلوجن مواقيت)"
      ;;
    "e2-picons")
      API_URL="https://api.github.com/repos/kiddac/E2_Piconizer/commits?per_page=1"
      CMD_OPKG='rm -rf /tmp/e2piconizer.tar.gz /tmp/E2_Piconizer-master && wget -q "--no-check-certificate" https://github.com/kiddac/E2_Piconizer/archive/refs/heads/master.tar.gz -O /tmp/e2piconizer.tar.gz && tar -xzf /tmp/e2piconizer.tar.gz -C /tmp && cp -rf /tmp/E2_Piconizer-master/E2Piconizer/usr/* /usr/ && rm -rf /tmp/e2piconizer.tar.gz /tmp/E2_Piconizer-master'
      CMD_DPKG='rm -rf /tmp/e2piconizer.tar.gz /tmp/E2_Piconizer-master && wget -q "--no-check-certificate" https://github.com/kiddac/E2_Piconizer/archive/refs/heads/master.tar.gz -O /tmp/e2piconizer.tar.gz && tar -xzf /tmp/e2piconizer.tar.gz -C /tmp && cp -rf /tmp/E2_Piconizer-master/E2Piconizer/usr/* /usr/ && rm -rf /tmp/e2piconizer.tar.gz /tmp/E2_Piconizer-master'
      PLUGIN_NAME="E2Picons (E2Piconizer)"
      ;;
    "ch-logo-changer")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/chlogochanger/chlogochanger.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/chlogochanger/chlogochanger.sh -O - | /bin/sh'
      PLUGIN_NAME="Ch Logo Changer"
      ;;
    "ciefp-picon-manager")
      API_URL="https://api.github.com/repos/ciefp/CiefpPiconManager/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpPiconManager/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpPiconManager/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="ciefp Picon Manager"
      ;;
    "picon-updater")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='opkg install enigma2-plugin-extensions-piconsupdater || wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/piconinstaller/piconinstaller.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/piconinstaller/piconinstaller.sh -O - | /bin/sh'
      PLUGIN_NAME="Picon Updater"
      ;;
    "raed-black-picon")
      API_URL="https://api.github.com/repos/fairbird/RaedQuickSignal/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/RaedQuickSignal/main/picons/installerBlackPicons.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/RaedQuickSignal/main/picons/installerBlackPicons.sh -O - | /bin/sh'
      PLUGIN_NAME="Raed Black Picon (Read Black Picon)"
      ;;
    "raed-white-picon")
      API_URL="https://api.github.com/repos/fairbird/RaedQuickSignal/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/RaedQuickSignal/main/picons/installerWhitePicons.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/fairbird/RaedQuickSignal/main/picons/installerWhitePicons.sh -O - | /bin/sh'
      PLUGIN_NAME="Raed White Picon (Read White Picon)"
      ;;
    "image-downloader-plugin")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/image-downloader/image-downloader.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/image-downloader/image-downloader.sh -O - | /bin/sh'
      PLUGIN_NAME="Image Downloader (Flash Online)"
      ;;
    "multiboot-flashonline")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/multiboot-flashonline/multiboot-flashonline.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/multiboot-flashonline/multiboot-flashonline.sh -O - | /bin/sh'
      PLUGIN_NAME="MultiBoot FlashOnline"
      ;;
    "image-egami")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); DIR=/media/hdd/images; [ -d /media/hdd ] || DIR=/media/usb/images; [ -d /media/usb ] || [ -d /media/hdd ] || DIR=/tmp/images; mkdir -p $DIR; echo "[mizou1984] EGAMI Image Fetcher | Box: $BOX | Save: $DIR"; FILE=$(wget -qO- --no-check-certificate https://image.egami-image.com/index.php?open=$BOX | grep -oE "egami-[0-9A-Za-z._-]+\.zip" | head -n 1); if [ -n "$FILE" ]; then echo "[mizou1984] Downloading $FILE ..."; wget --no-check-certificate -O "$DIR/$FILE" "https://image.egami-image.com/$BOX/$FILE" && echo "[mizou1984] Saved to $DIR/$FILE — Flash via Image Manager / Flash Online!"; else echo "[mizou1984] Box $BOX: Visit https://egami-image.com or install Image Downloader plugin from this Images menu."; fi'
      CMD_DPKG='echo "[mizou1984] EGAMI Official Portal: https://egami-image.com — Install Image Downloader plugin from this menu for online flashing."'
      PLUGIN_NAME="EGAMI Image (11.0 Live — Select Box)"
      ;;
    "image-openpli")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); DIR=/media/hdd/images; [ -d /media/hdd ] || DIR=/media/usb/images; [ -d /media/usb ] || [ -d /media/hdd ] || DIR=/tmp/images; mkdir -p $DIR; echo "[mizou1984] OpenPLi Image Fetcher | Box: $BOX | Save: $DIR"; FILE=$(wget -qO- --no-check-certificate https://downloads.openpli.org/builds/$BOX/ | grep -oE "openpli-[0-9A-Za-z._-]+\.zip" | head -n 1); if [ -n "$FILE" ]; then echo "[mizou1984] Downloading $FILE ..."; wget --no-check-certificate -O "$DIR/$FILE" "https://downloads.openpli.org/builds/$BOX/$FILE" && echo "[mizou1984] Saved to $DIR/$FILE — Flash via Image Manager / ofgwrite!"; else echo "[mizou1984] Box $BOX: Visit https://openpli.org/download or use Image Downloader plugin in this menu."; fi'
      CMD_DPKG='echo "[mizou1984] OpenPLi Official Portal: https://openpli.org/download"'
      PLUGIN_NAME="OpenPLi Image (9.2 Live — All Boxes)"
      ;;
    "image-openbh")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); DIR=/media/hdd/images; [ -d /media/hdd ] || DIR=/media/usb/images; [ -d /media/usb ] || [ -d /media/hdd ] || DIR=/tmp/images; mkdir -p $DIR; echo "[mizou1984] OpenBH Image Fetcher | Box: $BOX | Save: $DIR"; FILE=$(wget -qO- --no-check-certificate https://images.openbh.net/index.php?open=$BOX | grep -oE "openbh-[0-9A-Za-z._-]+\.zip" | head -n 1); if [ -n "$FILE" ]; then echo "[mizou1984] Downloading $FILE ..."; wget --no-check-certificate -O "$DIR/$FILE" "https://images.openbh.net/$BOX/$FILE" && echo "[mizou1984] Saved to $DIR/$FILE — Flash via Image Manager / Flash Online!"; else echo "[mizou1984] Box $BOX: Visit https://images.openbh.net or install Image Downloader plugin from this menu."; fi'
      CMD_DPKG='echo "[mizou1984] OpenBH Official Portal: https://images.openbh.net"'
      PLUGIN_NAME="OpenBH Image (6.0 Live — All Boxes)"
      ;;
    "image-blackhole")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); echo "===================================================="; echo "[mizou1984] BlackHole Official Image (Vu+ Receivers)"; echo "Detected Box: $BOX | Arch: $(uname -m)"; echo "Official Vu+ BlackHole Portal: https://www.vuplus-community.net"; echo "OpenBlackHole Modern Py3 Portal: https://images.openbh.net"; echo "Tip: For direct TV flashing install Image Downloader plugin above."; echo "===================================================="'
      CMD_DPKG='echo "[mizou1984] BlackHole Official Portal: https://www.vuplus-community.net (Vu+ receivers only)"'
      PLUGIN_NAME="BlackHole / OpenBH Vu+ (Live — All Vu+)"
      ;;
    "image-openatv")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); DIR=/media/hdd/images; [ -d /media/hdd ] || DIR=/media/usb/images; [ -d /media/usb ] || [ -d /media/hdd ] || DIR=/tmp/images; mkdir -p $DIR; echo "[mizou1984] OpenATV Image Fetcher | Box: $BOX | Save: $DIR"; FILE=$(wget -qO- --no-check-certificate https://images.mynonpublic.com/openatv/7.5.1/index.php?open=$BOX | grep -oE "openatv-7\.5\.1-[0-9A-Za-z._-]+\.zip" | head -n 1); if [ -n "$FILE" ]; then echo "[mizou1984] Downloading $FILE ..."; wget --no-check-certificate -O "$DIR/$FILE" "https://images.mynonpublic.com/openatv/7.5.1/$BOX/$FILE" && echo "[mizou1984] Saved to $DIR/$FILE — Flash via Menu > Setup > Software Management > Flash Online!"; else echo "[mizou1984] Box $BOX: Visit https://images.mynonpublic.com/openatv/7.5.1/index.php?open=$BOX"; fi'
      CMD_DPKG='echo "[mizou1984] OpenATV Official Portal: https://images.mynonpublic.com/openatv/7.5.1/"'
      PLUGIN_NAME="OpenATV Image (8.0 / 8.1 Live — 336+ Boxes)"
      ;;
    "image-openspa")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); DIR=/media/hdd/images; [ -d /media/hdd ] || DIR=/media/usb/images; [ -d /media/usb ] || [ -d /media/hdd ] || DIR=/tmp/images; mkdir -p $DIR; echo "[mizou1984] OpenSPA 8.4 | Box: $BOX | Portal: https://openspa.webhop.info"; echo "Install Image Downloader plugin above to flash OpenSPA directly online."'
      CMD_DPKG='echo "[mizou1984] OpenSPA Official Portal: https://openspa.webhop.info"'
      PLUGIN_NAME="OpenSPA Image (Live — All Boxes)"
      ;;
    "image-openvix")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); echo "[mizou1984] OpenViX 6.7 | Box: $BOX | Official Downloads: https://www.openvix.co.uk/index.php/downloads/"; echo "Install Image Downloader plugin in this menu for one-click online flashing."'
      CMD_DPKG='echo "[mizou1984] OpenViX Official Portal: https://www.openvix.co.uk/index.php/downloads/"'
      PLUGIN_NAME="OpenViX Image (6.9 Live — 71+ Boxes)"
      ;;
    "image-pure2")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); echo "[mizou1984] PurE2 7.4 | Box: $BOX | Official Portal: https://www.pur-e2.club/OU/images/7.4/"; echo "Tip: Use Image Downloader plugin above to flash PurE2 directly from TV."'
      CMD_DPKG='echo "[mizou1984] PurE2 Official Portal: https://www.pur-e2.club/OU/images/7.4/"'
      PLUGIN_NAME="PurE2 Image (7.6 Live — All Boxes)"
      ;;
    "image-openhdf")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); DIR=/media/hdd/images; [ -d /media/hdd ] || DIR=/media/usb/images; [ -d /media/usb ] || [ -d /media/hdd ] || DIR=/tmp/images; mkdir -p $DIR; echo "[mizou1984] OpenHDF Fetcher | Box: $BOX | Save: $DIR"; FILE=$(wget -qO- --no-check-certificate https://v73.hdfreaks.cc/$BOX/ | grep -oE "openhdf-[0-9A-Za-z._-]+\.zip" | tail -n 1); if [ -n "$FILE" ]; then echo "[mizou1984] Downloading $FILE ..."; wget --no-check-certificate -O "$DIR/$FILE" "https://v73.hdfreaks.cc/$BOX/$FILE" && echo "[mizou1984] Saved to $DIR/$FILE!"; else echo "[mizou1984] Box $BOX: Visit https://v73.hdfreaks.cc/$BOX/"; fi'
      CMD_DPKG='echo "[mizou1984] OpenHDF Official Portal: https://v73.hdfreaks.cc/"'
      PLUGIN_NAME="OpenHDF Image (7.5 Live — 74+ Boxes)"
      ;;
    "image-opendroid")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); echo "[mizou1984] OpenDroid 7.5 | Box: $BOX | Official Portal: https://opendroid.org"; echo "Install Image Downloader plugin above for direct TV flashing."'
      CMD_DPKG='echo "[mizou1984] OpenDroid Official Portal: https://opendroid.org"'
      PLUGIN_NAME="OpenDroid Image (8.1.2 Live — All Boxes)"
      ;;
    "image-vti")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/boxtype 2>/dev/null || cat /proc/stb/info/model 2>/dev/null || hostname); echo "[mizou1984] VTi 15.0.02 (Vu+ Exclusive) | Box: $BOX"; echo "Official Portal: https://www.vuplus-support.org/wbb4/vtisoftware/"'
      CMD_DPKG='echo "[mizou1984] VTi Official Portal: https://www.vuplus-support.org/wbb4/vtisoftware/"'
      PLUGIN_NAME="VTi Image (Vu+ Team 15.0.02 Official)"
      ;;
    "image-dreamos")
      API_URL=""
      CMD_OPKG='BOX=$(cat /proc/stb/info/model 2>/dev/null || hostname); echo "[mizou1984] DreamOS / GP4.2 | Box: $BOX | Portal: https://dreamboxupdate.com"'
      CMD_DPKG='BOX=$(cat /proc/stb/info/model 2>/dev/null || hostname); echo "[mizou1984] DreamOS / GP4.2 | Box: $BOX | Portal: https://dreamboxupdate.com"'
      PLUGIN_NAME="DreamOS / GP4.2 (Dreambox Official)"
      ;;
    "image-hdsatelit")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Open HDSatelit inside mizou1984 TV Store to browse all boxes & download latest .zip from https://stb.hdsatelit.com/en/receptoare/"'
      CMD_DPKG='echo "[mizou1984] HDSatelit Official Portal: https://stb.hdsatelit.com/en/receptoare/"'
      PLUGIN_NAME="HDSatelit Image (0.7.8 Live — All Boxes)"
      ;;
    "image-hyperion")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Open Hyperion zukonMOD inside mizou1984 TV Store to browse all boxes & download latest .zip from https://zukon.pl/app.php/downloadsystem"'
      CMD_DPKG='echo "[mizou1984] Hyperion zukonMOD Portal: https://zukon.pl/app.php/downloadsystem"'
      PLUGIN_NAME="Hyperion zukonMOD (PKTeam X.2 Live — All Boxes)"
      ;;
    "neoboot")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.65.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.65.sh -O - | /bin/sh'
      PLUGIN_NAME="NeoBoot (MultiBoot)"
      ;;
    "neoboot-duo4k")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-duo4k.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-duo4k.sh -O - | /bin/sh'
      PLUGIN_NAME="NeoBoot (Vu+ Duo 4K / 4K SE Edition)"
      ;;
    "egamiboot")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/egamiboot/egamiboot.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/egamiboot/egamiboot.sh -O - | /bin/sh'
      PLUGIN_NAME="EGAMI Boot (MultiBoot)"
      ;;
    "openmultiboot")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/openmultiboot/openmultiboot-2.6.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/openmultiboot/openmultiboot-2.6.sh -O - | /bin/sh'
      PLUGIN_NAME="OpenMultiboot"
      ;;
    "barryallen")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/barryallen/barryallen.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/barryallen/barryallen.sh -O - | /bin/sh'
      PLUGIN_NAME="BarryAllen MultiBoot (DreamOS)"
      ;;
    "iptosat")
      API_URL=""
      CMD_OPKG='wget -q --no-check-certificate -O /tmp/iptosat.tar.gz https://github.com/zKhadiri/IPtoSAT/archive/refs/heads/main.tar.gz && tar -xzf /tmp/iptosat.tar.gz -C /tmp && mkdir -p /usr/lib/enigma2/python/Plugins/Extensions/IPtoSAT && cp -rf /tmp/IPtoSAT-main/src/IPtoSAT/* /usr/lib/enigma2/python/Plugins/Extensions/IPtoSAT/ && [ -f /etc/enigma2/iptosat.json ] || cp -f /tmp/IPtoSAT-main/src/etc/enigma2/iptosat.json /etc/enigma2/iptosat.json 2>/dev/null; rm -rf /tmp/iptosat.tar.gz /tmp/IPtoSAT-main && echo "[mizou1984] IPtoSAT installed! Restart Enigma2 GUI."'
      CMD_DPKG='wget -q --no-check-certificate -O /tmp/iptosat.tar.gz https://github.com/zKhadiri/IPtoSAT/archive/refs/heads/main.tar.gz && tar -xzf /tmp/iptosat.tar.gz -C /tmp && mkdir -p /usr/lib/enigma2/python/Plugins/Extensions/IPtoSAT && cp -rf /tmp/IPtoSAT-main/src/IPtoSAT/* /usr/lib/enigma2/python/Plugins/Extensions/IPtoSAT/ && [ -f /etc/enigma2/iptosat.json ] || cp -f /tmp/IPtoSAT-main/src/etc/enigma2/iptosat.json /etc/enigma2/iptosat.json 2>/dev/null; rm -rf /tmp/iptosat.tar.gz /tmp/IPtoSAT-main && echo "[mizou1984] IPtoSAT installed! Restart Enigma2 GUI."'
      PLUGIN_NAME="IPtoSAT"
      ;;
    "jedimakerxtream")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/jedimakerxtream/jedimakerxtream.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/jedimakerxtream/jedimakerxtream.sh -O - | /bin/sh'
      PLUGIN_NAME="JediMakerXtream"
      ;;
    "server-coloring")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/ServerColoring/main/fury/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/ServerColoring/main/fury/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="ServerColoring (Yassin7 / Fury)"
      ;;
    "oaweather")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/oaweather/oaweather.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/oaweather/oaweather.sh -O - | /bin/sh'
      PLUGIN_NAME="OAWeather (Weather Plugin)"
      ;;
    "weather-msn")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/weathermsn/weathermsn.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/weathermsn/weathermsn.sh -O - | /bin/sh'
      PLUGIN_NAME="MSN Weather"
      ;;
    "theweather")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/theweather/theweather.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/theweather/theweather.sh -O - | /bin/sh'
      PLUGIN_NAME="TheWeather"
      ;;
    "visualweather")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/visualweather/visualweather.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/visualweather/visualweather.sh -O - | /bin/sh'
      PLUGIN_NAME="VisualWeather"
      ;;
    "weatherplugin")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/weatherplugin/weatherplugin.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/weatherplugin/weatherplugin.sh -O - | /bin/sh'
      PLUGIN_NAME="WeatherPlugin (Classic)"
      ;;
    "skyblue-smartaddons")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/smartaddonspanel/smartaddonspanel.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/smartaddonspanel/smartaddonspanel.sh -O - | /bin/sh'
      PLUGIN_NAME="SkyBlue — SmartAddons & Plugins Hub"
      ;;
    "skyblue-boxtools")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/boxtools/boxtools.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/boxtools/boxtools.sh -O - | /bin/sh'
      PLUGIN_NAME="SkyBlue — BoxTools & System Optimizer"
      ;;
    "skyblue-tvaddon")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/tvaddon/tvaddon.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/tvaddon/tvaddon.sh -O - | /bin/sh'
      PLUGIN_NAME="SkyBlue — TVAddon & Stream Suite"
      ;;
    "skyblue-tvmanager")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/tvmanager/tvmanager.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/tvmanager/tvmanager.sh -O - | /bin/sh'
      PLUGIN_NAME="SkyBlue — TVManager & Softcam Control"
      ;;
    "mohammed-skin")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/mido00020/MohammedSkin/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/mido00020/MohammedSkin/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="MohammedSkin FHD"
      ;;
    "advanced-bootlogo")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/advancedbootlogo/advancedbootlogo.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/advancedbootlogo/advancedbootlogo.sh -O - | /bin/sh'
      PLUGIN_NAME="Advanced Bootlogo Manager"
      ;;
    "bootlogo-eliesat")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/eliesat/bootlogos-eliesat-special-edition-1.0.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/eliesat/bootlogos-eliesat-special-edition-1.0.sh -O - | /bin/sh'
      PLUGIN_NAME="ElieSat Special Edition 4K Bootlogos"
      ;;
    "bootlogo-euro-sports")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/euro2024/bootlogos-euro2024.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/euro2024/bootlogos-euro2024.sh -O - | /bin/sh'
      PLUGIN_NAME="Euro & Football Sports Bootlogos"
      ;;
    "bootlogo-nature")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/nature/bootlogos-nature.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/nature/bootlogos-nature.sh -O - | /bin/sh'
      PLUGIN_NAME="Nature 4K UHD Bootlogos"
      ;;
    "bootlogo-city")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/city/bootlogos-city.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/city/bootlogos-city.sh -O - | /bin/sh'
      PLUGIN_NAME="City Night 4K Bootlogos"
      ;;
    "bootlogo-moon")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/moon/bootlogos-moon.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/moon/bootlogos-moon.sh -O - | /bin/sh'
      PLUGIN_NAME="Moon & Space 4K Bootlogos"
      ;;
    "bootlogo-ramadan")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/ramadan/bootlogos-ramadan.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/ramadan/bootlogos-ramadan.sh -O - | /bin/sh'
      PLUGIN_NAME="Ramadan & Islamic Bootlogos"
      ;;
    "bootlogo-smart")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/smart/bootlogos-smart.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/smart/bootlogos-smart.sh -O - | /bin/sh'
      PLUGIN_NAME="Smart Minimal 4K Bootlogos"
      ;;
    "bootlogo-kids")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/bootlogokids/bootlogokids-stony272.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/bootlogokids/bootlogokids-stony272.sh -O - | /bin/sh'
      PLUGIN_NAME="Kids & Animation Bootlogos (Stony272)"
      ;;
    "channels-ciefp-motor")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/ciefp-motor/ciefp-motor.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/ciefp-motor/ciefp-motor.sh -O - | /bin/sh'
      PLUGIN_NAME="Ciefp Settings — All Satellites Motor"
      ;;
    "channels-ciefp-panel")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpsettingsPanel/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpsettingsPanel/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Ciefp Settings Panel (Auto-Updater)"
      ;;
    "channels-morph883")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/morpheus883/morpheus883-motor.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/morpheus883/morpheus883-motor.sh -O - | /bin/sh'
      PLUGIN_NAME="Morpheus883 Settings (Pro Motor)"
      ;;
    "channels-vhannibal-motor")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/vhannibal/vhannibal-motor.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/vhannibal/vhannibal-motor.sh -O - | /bin/sh'
      PLUGIN_NAME="Vhannibal Settings (Italian Motor & Dual)"
      ;;
    "channels-vhannibal-autosetting")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/vhannibal-settings-motor/vhannibal-settings-motor.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/vhannibal-settings-motor/vhannibal-settings-motor.sh -O - | /bin/sh'
      PLUGIN_NAME="Vhannibal Autosetting Plugin"
      ;;
    "channels-mohamed-os")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/mohamed-os/mohamed-os-motor.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/mohamed-os/mohamed-os-motor.sh -O - | /bin/sh'
      PLUGIN_NAME="MOHAMED_OS Settings (Nilesat + Motor)"
      ;;
    "channels-novaler-motor")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/novaler-motor/novaler-motor.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/novaler-motor/novaler-motor.sh -O - | /bin/sh'
      PLUGIN_NAME="Novaler Motor Settings (All Satellites)"
      ;;
    "channels-gioppygio")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/gioppygio/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/settings/-/raw/main/gioppygio/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="GioppyGio Settings & Satellites.xml"
      ;;
    "backup-all-in-one-now")
      API_URL=""
      CMD_OPKG='DIR=/media/hdd/mizou1984_backups; [ -d /media/hdd ] || DIR=/media/usb/mizou1984_backups; [ -d /media/hdd ] || [ -d /media/usb ] || DIR=/tmp/mizou1984_backups; mkdir -p "$DIR"; TS=$(date +%Y%m%d_%H%M); OUT="$DIR/mizou_all_backup_$TS.tar.gz"; opkg list-installed > /etc/enigma2/installed_packages.txt 2>/dev/null || true; tar -czf "$OUT" /etc/enigma2 /etc/tuxbox/config /usr/keys /var/keys /etc/CCcam.cfg /etc/mizou1984_store 2>/dev/null || true; ls -lh "$OUT" && echo "[mizou1984] ALL-IN-ONE BACKUP SAVED TO $OUT"'
      CMD_DPKG='DIR=/media/hdd/mizou1984_backups; [ -d /media/hdd ] || DIR=/media/usb/mizou1984_backups; [ -d /media/hdd ] || [ -d /media/usb ] || DIR=/tmp/mizou1984_backups; mkdir -p "$DIR"; TS=$(date +%Y%m%d_%H%M); OUT="$DIR/mizou_all_backup_$TS.tar.gz"; tar -czf "$OUT" /etc/enigma2 /etc/tuxbox/config /usr/keys /var/keys /etc/CCcam.cfg /etc/mizou1984_store 2>/dev/null || true; ls -lh "$OUT" && echo "[mizou1984] ALL-IN-ONE BACKUP SAVED TO $OUT"'
      PLUGIN_NAME="[Backup] All-in-One Backup (Channels + Emus + Subs + Settings)"
      ;;
    "backup-full-image-now")
      API_URL=""
      CMD_OPKG='if [ -x /usr/lib/enigma2/python/Plugins/Extensions/BackupSuite/backup.sh ]; then sh /usr/lib/enigma2/python/Plugins/Extensions/BackupSuite/backup.sh hdd; else echo "[mizou1984] Installing BackupSuite for Full Image Backup..."; wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/backupsuite/backupsuite.sh -O - | /bin/sh; fi'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/backupsuite/backupsuite.sh -O - | /bin/sh'
      PLUGIN_NAME="[Backup] Full Image Backup (الصورة كاملة)"
      ;;
    "backup-channels-now")
      API_URL=""
      CMD_OPKG='DIR=/media/hdd/mizou1984_backups; [ -d /media/hdd ] || DIR=/media/usb/mizou1984_backups; [ -d /media/hdd ] || [ -d /media/usb ] || DIR=/tmp/mizou1984_backups; mkdir -p "$DIR"; TS=$(date +%Y%m%d_%H%M); OUT="$DIR/mizou_channels_$TS.tar.gz"; tar -czf "$OUT" /etc/enigma2/lamedb* /etc/enigma2/*.tv /etc/enigma2/*.radio /etc/enigma2/bouquets.* /etc/enigma2/blacklist /etc/enigma2/whitelist /etc/tuxbox/satellites.xml 2>/dev/null || true; ls -lh "$OUT" && echo "[mizou1984] CHANNELS BACKUP SAVED TO $OUT"'
      CMD_DPKG='DIR=/media/hdd/mizou1984_backups; [ -d /media/hdd ] || DIR=/media/usb/mizou1984_backups; [ -d /media/hdd ] || [ -d /media/usb ] || DIR=/tmp/mizou1984_backups; mkdir -p "$DIR"; TS=$(date +%Y%m%d_%H%M); OUT="$DIR/mizou_channels_$TS.tar.gz"; tar -czf "$OUT" /etc/enigma2/lamedb* /etc/enigma2/*.tv /etc/enigma2/*.radio /etc/enigma2/bouquets.* /etc/enigma2/blacklist /etc/enigma2/whitelist /etc/tuxbox/satellites.xml 2>/dev/null || true; ls -lh "$OUT" && echo "[mizou1984] CHANNELS BACKUP SAVED TO $OUT"'
      PLUGIN_NAME="[Backup] Channels & Bouquets Backup (باك اب القنوات)"
      ;;
    "backup-emus-subs-now")
      API_URL=""
      CMD_OPKG='DIR=/media/hdd/mizou1984_backups; [ -d /media/hdd ] || DIR=/media/usb/mizou1984_backups; [ -d /media/hdd ] || [ -d /media/usb ] || DIR=/tmp/mizou1984_backups; mkdir -p "$DIR"; TS=$(date +%Y%m%d_%H%M); OUT="$DIR/mizou_emus_subs_$TS.tar.gz"; tar -czf "$OUT" /etc/tuxbox/config /usr/keys /var/keys /etc/CCcam.cfg /etc/enigma2/xstreamity /etc/enigma2/jediplaylists /etc/enigma2/MultiStalkerPro.json /etc/enigma2/iptosat.json /etc/enigma2/e2m3u2bouquet 2>/dev/null || true; ls -lh "$OUT" && echo "[mizou1984] EMUS & SUBSCRIPTIONS BACKUP SAVED TO $OUT"'
      CMD_DPKG='DIR=/media/hdd/mizou1984_backups; [ -d /media/hdd ] || DIR=/media/usb/mizou1984_backups; [ -d /media/hdd ] || [ -d /media/usb ] || DIR=/tmp/mizou1984_backups; mkdir -p "$DIR"; TS=$(date +%Y%m%d_%H%M); OUT="$DIR/mizou_emus_subs_$TS.tar.gz"; tar -czf "$OUT" /etc/tuxbox/config /usr/keys /var/keys /etc/CCcam.cfg /etc/enigma2/xstreamity /etc/enigma2/jediplaylists /etc/enigma2/MultiStalkerPro.json /etc/enigma2/iptosat.json /etc/enigma2/e2m3u2bouquet 2>/dev/null || true; ls -lh "$OUT" && echo "[mizou1984] EMUS & SUBSCRIPTIONS BACKUP SAVED TO $OUT"'
      PLUGIN_NAME="[Backup] Emus & Subscriptions Backup (الاشتراكات والإيمو)"
      ;;
    "backup-restore-now")
      API_URL=""
      CMD_OPKG='LATEST=$(ls -t /media/hdd/mizou1984_backups/*.tar.gz /media/usb/mizou1984_backups/*.tar.gz /tmp/mizou1984_backups/*.tar.gz 2>/dev/null | head -n 1); if [ -n "$LATEST" ]; then echo "[mizou1984] Restoring $LATEST ..."; tar -xzf "$LATEST" -C / && echo "[mizou1984] RESTORE COMPLETE! Restart Enigma2 GUI."; else echo "[mizou1984] No backup archives found yet."; fi'
      CMD_DPKG='LATEST=$(ls -t /media/hdd/mizou1984_backups/*.tar.gz /media/usb/mizou1984_backups/*.tar.gz /tmp/mizou1984_backups/*.tar.gz 2>/dev/null | head -n 1); if [ -n "$LATEST" ]; then echo "[mizou1984] Restoring $LATEST ..."; tar -xzf "$LATEST" -C / && echo "[mizou1984] RESTORE COMPLETE! Restart Enigma2 GUI."; else echo "[mizou1984] No backup archives found yet."; fi'
      PLUGIN_NAME="[Restore] Restore Saved Backup (استعادة نسخة احتياطية)"
      ;;
    "backup-flash")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/backupflashe/backupflashe.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/backupflashe/backupflashe.sh -O - | /bin/sh'
      PLUGIN_NAME="BackupFlash (Full Image & Online Flash)"
      ;;
    "cccam-adder")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emil237/plugins/refs/heads/main/easy-cccam/easy-cccam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emil237/plugins/refs/heads/main/easy-cccam/easy-cccam.sh -O - | /bin/sh'
      PLUGIN_NAME="CCcam Adder (Easy-CCcam)"
      ;;
    "multicam-adder")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/refs/heads/main/MultiCamAdder/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/refs/heads/main/MultiCamAdder/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="MultiCamAdder (CCcam / OSCam / NCam)"
      ;;
    "enigma2-reader-adder")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/refs/heads/main/enigma2readeradder/enigma2readeradder.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/refs/heads/main/enigma2readeradder/enigma2readeradder.sh -O - | /bin/sh'
      PLUGIN_NAME="Enigma2 Reader Adder (OSCam / NCam / CCcam)"
      ;;
    "dreamosat-xline")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/dreamosatxline/dreamosatxline.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/dreamosatxline/dreamosatxline.sh -O - | /bin/sh'
      PLUGIN_NAME="DreamOSat XLine (CCcam / OSCam Line Adder)"
      ;;
    "cccam-info")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/cccaminfo/cccaminfo.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/cccaminfo/cccaminfo.sh -O - | /bin/sh'
      PLUGIN_NAME="CCcam Info"
      ;;
    "oscam-status")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/oscam-status/oscam-status.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/oscam-status/oscam-status.sh -O - | /bin/sh'
      PLUGIN_NAME="OSCam Status Viewer"
      ;;
    "freeserver-mino60")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/freeserver/freeserver.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/freeserver/freeserver.sh -O - | /bin/sh'
      PLUGIN_NAME="FreeServer (Mino60 Free CCcam / OSCam)"
      ;;
    "levi45-freeserver")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/levi45-freeserver/levi45-freeserver.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/levi45-freeserver/levi45-freeserver.sh -O - | /bin/sh'
      PLUGIN_NAME="Levi45 FreeServer"
      ;;
    "simple-zoom-panel")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/simple-zoom-panel/simple-zoom-panel.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/simple-zoom-panel/simple-zoom-panel.sh -O - | /bin/sh'
      PLUGIN_NAME="Simple Zoom Panel (Free Servers)"
      ;;
    "zoom-freeserver")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/zoom/zoom.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/zoom/zoom.sh -O - | /bin/sh'
      PLUGIN_NAME="Zoom FreeServer (CFG Zoom Final)"
      ;;
    "server-eaglesat")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/servereaglesat/servereaglesat.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/servereaglesat/servereaglesat.sh -O - | /bin/sh'
      PLUGIN_NAME="Server EagleSat (Free Servers)"
      ;;
    "skyblue-player")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/zouplayer/zouplayer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/zouplayer/zouplayer.sh -O - | /bin/sh'
      PLUGIN_NAME="SkyBlue Player (IPTV & VOD Media Player)"
      ;;
    "skyblue-subtitle-e2")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/aisubtitle-hybrid/aisubtitle-hybrid.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/aisubtitle-hybrid/aisubtitle-hybrid.sh -O - | /bin/sh'
      PLUGIN_NAME="Sky Blue Subtitle E2 (Hybrid AI & Online Subtitles)"
      ;;
    "ciefp-opensubtitles")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpOpenSubtitles/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpOpenSubtitles/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Ciefp OpenSubtitles"
      ;;
    "dish-pointer")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpDishPointer/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpDishPointer/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Dish Pointer (CiefpDishPointer)"
      ;;
    "screen-grab")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpScreenGrab/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpScreenGrab/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Screen Grab (CiefpScreenGrab)"
      ;;
    "screen-grabber")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/screengrabber/screengrabber.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/screengrabber/screengrabber.sh -O - | /bin/sh'
      PLUGIN_NAME="ScreenGrabber"
      ;;
    "shoot-your-screen")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/shootyourscreen/shootyourscreen.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/shootyourscreen/shootyourscreen.sh -O - | /bin/sh'
      PLUGIN_NAME="ShootYourScreen"
      ;;
    "internet-speedtest")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/internetspeedtest/internet-speed-test.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/internetspeedtest/internet-speed-test.sh -O - | /bin/sh'
      PLUGIN_NAME="Internet SpeedTest"
      ;;
    "e2-doctor")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/OliOli2013/E2-Doctor-Plugin/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/OliOli2013/E2-Doctor-Plugin/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="E2 Doctor (System Diagnostic & Auto-Repair)"
      ;;
    "xcplugin-iptv")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xcplugin-forever/xcplugin-forever.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xcplugin-forever/xcplugin-forever.sh -O - | /bin/sh'
      PLUGIN_NAME="XCplugin IPTV (XCPlugin Forever)"
      ;;
    "xtraevent-6-890")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://github.com/emilnabil/download-plugins/raw/refs/heads/main/xtraevent-6.890.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://github.com/emilnabil/download-plugins/raw/refs/heads/main/xtraevent-6.890.sh -O - | /bin/sh'
      PLUGIN_NAME="XtraEvent v6.890 (All-Python Latest)"
      ;;
    "xtraevent-6-840")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://github.com/emilnabil/download-plugins/raw/refs/heads/main/xtraevent/xtraevent-6.840.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://github.com/emilnabil/download-plugins/raw/refs/heads/main/xtraevent/xtraevent-6.840.sh -O - | /bin/sh'
      PLUGIN_NAME="XtraEvent v6.840 (Python 3 Mod)"
      ;;
    "xtraevent-6-7")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-6.7.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-6.7.sh -O - | /bin/sh'
      PLUGIN_NAME="XtraEvent v6.7 (ElieSat Edition)"
      ;;
    "xtraevent-6-6")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-6.6.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-6.6.sh -O - | /bin/sh'
      PLUGIN_NAME="XtraEvent v6.6 (Stable)"
      ;;
    "xtraevent-5-3")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-5.3.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/xtraevent/xtraevent-5.3.sh -O - | /bin/sh'
      PLUGIN_NAME="XtraEvent v5.3 (Light Edition)"
      ;;
    "xtraevent-4-6")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://github.com/emil237/download-plugins/raw/main/Xtraevent-v4.6.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://github.com/emil237/download-plugins/raw/main/Xtraevent-v4.6.sh -O - | /bin/sh'
      PLUGIN_NAME="XtraEvent v4.6 (Py2/Py3)"
      ;;
    "xtraevent-mnasr")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://github.com/popking159/xtraeventplugin/raw/main/xtraevent-install.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://github.com/popking159/xtraeventplugin/raw/main/xtraevent-install.sh -O - | /bin/sh'
      PLUGIN_NAME="XtraEvent Mod (by M.Nasr)"
      ;;
    "quran-mizouh")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/mizouh1984/quran_mizouh/main/install_quran_mizouh_allinone.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/mizouh1984/quran_mizouh/main/install_quran_mizouh_allinone.sh -O - | /bin/sh'
      PLUGIN_NAME="Quran Reader - mizouh (قارئ القرآن)"
      ;;
    "hd-glass-17")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/fullhdglass17/fullhdglass17.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/fullhdglass17/fullhdglass17.sh -O - | /bin/sh'
      PLUGIN_NAME="HD Glass 17 (FullHDGlass17)"
      ;;
    "kraven-hd")
      API_URL=""
      CMD_OPKG='rm -rf /tmp/kravenhd.tar.gz /tmp/kravenhd_extract && mkdir -p /tmp/kravenhd_extract && (wget --no-check-certificate -q -O /tmp/kravenhd.tar.gz https://codeload.github.com/KravenHD/KravenHD/tar.gz/refs/heads/master || curl -fsSLk -o /tmp/kravenhd.tar.gz https://codeload.github.com/KravenHD/KravenHD/tar.gz/refs/heads/master) && tar -xzf /tmp/kravenhd.tar.gz -C /tmp/kravenhd_extract && cp -rf /tmp/kravenhd_extract/KravenHD-master/usr / && ([ -d /tmp/kravenhd_extract/KravenHD-master/etc ] && cp -rf /tmp/kravenhd_extract/KravenHD-master/etc / || true) && rm -rf /tmp/kravenhd.tar.gz /tmp/kravenhd_extract && echo "[mizou1984] KravenHD installed! Open KravenHD plugin & press GREEN to activate."'
      CMD_DPKG='rm -rf /tmp/kravenhd.tar.gz /tmp/kravenhd_extract && mkdir -p /tmp/kravenhd_extract && (wget --no-check-certificate -q -O /tmp/kravenhd.tar.gz https://codeload.github.com/KravenHD/KravenHD/tar.gz/refs/heads/master || curl -fsSLk -o /tmp/kravenhd.tar.gz https://codeload.github.com/KravenHD/KravenHD/tar.gz/refs/heads/master) && tar -xzf /tmp/kravenhd.tar.gz -C /tmp/kravenhd_extract && cp -rf /tmp/kravenhd_extract/KravenHD-master/usr / && ([ -d /tmp/kravenhd_extract/KravenHD-master/etc ] && cp -rf /tmp/kravenhd_extract/KravenHD-master/etc / || true) && rm -rf /tmp/kravenhd.tar.gz /tmp/kravenhd_extract && echo "[mizou1984] KravenHD installed! Open KravenHD plugin & press GREEN to activate."'
      PLUGIN_NAME="KravenHD Skin"
      ;;
    "kraven-fhd")
      API_URL=""
      CMD_OPKG='rm -rf /tmp/kravenfhd.tar.gz /tmp/kravenfhd_extract && mkdir -p /tmp/kravenfhd_extract && (wget --no-check-certificate -q -O /tmp/kravenfhd.tar.gz https://codeload.github.com/KravenHD/KravenFHD/tar.gz/refs/heads/master || curl -fsSLk -o /tmp/kravenfhd.tar.gz https://codeload.github.com/KravenHD/KravenFHD/tar.gz/refs/heads/master) && tar -xzf /tmp/kravenfhd.tar.gz -C /tmp/kravenfhd_extract && cp -rf /tmp/kravenfhd_extract/KravenFHD-master/usr / && ([ -d /tmp/kravenfhd_extract/KravenFHD-master/etc ] && cp -rf /tmp/kravenfhd_extract/KravenFHD-master/etc / || true) && rm -rf /tmp/kravenfhd.tar.gz /tmp/kravenfhd_extract && echo "[mizou1984] KravenFHD installed! Open KravenFHD plugin & press GREEN to activate."'
      CMD_DPKG='rm -rf /tmp/kravenfhd.tar.gz /tmp/kravenfhd_extract && mkdir -p /tmp/kravenfhd_extract && (wget --no-check-certificate -q -O /tmp/kravenfhd.tar.gz https://codeload.github.com/KravenHD/KravenFHD/tar.gz/refs/heads/master || curl -fsSLk -o /tmp/kravenfhd.tar.gz https://codeload.github.com/KravenHD/KravenFHD/tar.gz/refs/heads/master) && tar -xzf /tmp/kravenfhd.tar.gz -C /tmp/kravenfhd_extract && cp -rf /tmp/kravenfhd_extract/KravenFHD-master/usr / && ([ -d /tmp/kravenfhd_extract/KravenFHD-master/etc ] && cp -rf /tmp/kravenfhd_extract/KravenFHD-master/etc / || true) && rm -rf /tmp/kravenfhd.tar.gz /tmp/kravenfhd_extract && echo "[mizou1984] KravenFHD installed! Open KravenFHD plugin & press GREEN to activate."'
      PLUGIN_NAME="KravenFHD Skin (1080p)"
      ;;
    "skyblue-display-studio")
      API_URL=""
      CMD_OPKG='rm -f /tmp/enigma2-display-skins.ipk && (wget --no-check-certificate -q -O /tmp/enigma2-display-skins.ipk https://raw.githubusercontent.com/emilnabil/download-plugins/main/enigma2-display-skins.ipk || curl -fsSLk -o /tmp/enigma2-display-skins.ipk https://raw.githubusercontent.com/emilnabil/download-plugins/main/enigma2-display-skins.ipk) && opkg install --force-overwrite /tmp/enigma2-display-skins.ipk && rm -f /tmp/enigma2-display-skins.ipk'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/display/-/raw/main/lcdskin/display-oe-a-lcdskin-1.sh -O - | /bin/sh'
      PLUGIN_NAME="Sky Blue Display Studio (LCD/VFD Display Skins)"
      ;;
    "lcd4linux")
      API_URL=""
      CMD_OPKG='opkg update && (for _d in python3-dateutil python3-pillow python3-six python3-simplejson python-dateutil; do opkg install "$_d" >/dev/null 2>&1 || true; done) && (opkg install enigma2-plugin-extensions-lcd4linux || (rm -f /tmp/lcd4linux.ipk && (wget --no-check-certificate -q -O /tmp/lcd4linux.ipk https://raw.githubusercontent.com/oe-mirrors/enigma2-plugin-extensions-lcd4linux/master/lcd4linux.ipk || true) && [ -s /tmp/lcd4linux.ipk ] && opkg install --force-overwrite /tmp/lcd4linux.ipk; rm -f /tmp/lcd4linux.ipk)) && echo "[mizou1984] Lcd4linux + python3-dateutil ready! Configure via Menu -> Plugins -> Lcd4linux or mizou1984 LCD Studio."'
      CMD_DPKG='apt-get update && (for _d in python3-dateutil python3-pillow python3-six python3-simplejson; do apt-get install -y "$_d" >/dev/null 2>&1 || true; done) && apt-get install -y enigma2-plugin-extensions-lcd4linux && echo "[mizou1984] Lcd4linux + dependencies installed on DreamOS!"'
      PLUGIN_NAME="Lcd4linux (Color Front-Panel LCD/OLED Controller)"
      ;;
    "ciefp-oscam-editor")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpOscamEditor/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpOscamEditor/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Ciefp OSCam Editor"
      ;;
    "skyblue-football-events")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/footscores/footscores.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/footscores/footscores.sh -O - | /bin/sh'
      PLUGIN_NAME="Sky Blue Football Events (FootScores)"
      ;;
    "mount-manager")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/systemplugins/-/raw/main/mountmanager/mountmanager.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/systemplugins/-/raw/main/mountmanager/mountmanager.sh -O - | /bin/sh'
      PLUGIN_NAME="Mount Manager (HDD / USB / SD Mount Tool)"
      ;;
    "skyblue-blindscan")
      API_URL=""
      CMD_OPKG='opkg update >/dev/null 2>&1 || true; opkg install --force-overwrite enigma2-plugin-systemplugins-blindscan >/dev/null 2>&1 || true; (wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/feedsfinder/feedsfinder.sh -O - | /bin/sh) || true; SB="/usr/lib/enigma2/python/Plugins/Extensions/SkyBlueBlindScan"; mkdir -p "$SB"; touch "$SB/__init__.py"; printf "%s\n" "from Plugins.Plugin import PluginDescriptor" "from Screens.MessageBox import MessageBox" "def _open_bs(session, **kwargs):" "    for mod, cls in ((\"Plugins.SystemPlugins.Blindscan.plugin\", \"Blindscan\"), (\"Plugins.Extensions.FeedsFinder.plugin\", \"FeedsFinder\")):" "        try:" "            m = __import__(mod, fromlist=[cls])" "            session.open(getattr(m, cls))" "            return" "        except Exception:" "            pass" "    session.open(MessageBox, \"SkyBlueBlindScan: Blindscan tuner module not loaded for this tuner.\", MessageBox.TYPE_INFO, timeout=5)" "def Plugins(**kwargs):" "    return [PluginDescriptor(name=\"SkyBlueBlindScan\", description=\"SkyBlue BlindScan & Sat Feed Finder\", where=[PluginDescriptor.WHERE_PLUGINMENU, PluginDescriptor.WHERE_EXTENSIONSMENU], fnc=_open_bs)]" > "$SB/plugin.py"; echo "[mizou1984] SkyBlueBlindScan installed cleanly!"'
      CMD_DPKG='apt-get update >/dev/null 2>&1 || true; apt-get install -y enigma2-plugin-systemplugins-blindscan >/dev/null 2>&1 || true; (wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/feedsfinder/feedsfinder.sh -O - | /bin/sh) || true; SB="/usr/lib/enigma2/python/Plugins/Extensions/SkyBlueBlindScan"; mkdir -p "$SB"; touch "$SB/__init__.py"; printf "%s\n" "from Plugins.Plugin import PluginDescriptor" "from Screens.MessageBox import MessageBox" "def _open_bs(session, **kwargs):" "    for mod, cls in ((\"Plugins.SystemPlugins.Blindscan.plugin\", \"Blindscan\"), (\"Plugins.Extensions.FeedsFinder.plugin\", \"FeedsFinder\")):" "        try:" "            m = __import__(mod, fromlist=[cls])" "            session.open(getattr(m, cls))" "            return" "        except Exception:" "            pass" "    session.open(MessageBox, \"SkyBlueBlindScan: Blindscan tuner module not loaded for this tuner.\", MessageBox.TYPE_INFO, timeout=5)" "def Plugins(**kwargs):" "    return [PluginDescriptor(name=\"SkyBlueBlindScan\", description=\"SkyBlue BlindScan & Sat Feed Finder\", where=[PluginDescriptor.WHERE_PLUGINMENU, PluginDescriptor.WHERE_EXTENSIONSMENU], fnc=_open_bs)]" > "$SB/plugin.py"; echo "[mizou1984] SkyBlueBlindScan installed cleanly!"'
      PLUGIN_NAME="SkyBlue Scan (SkyBlueBlindScan & Feed Finder)"
      ;;
    "neoboot-gutosie")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/gutosie/neoboot/master/iNB.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/gutosie/neoboot/master/iNB.sh -O - | /bin/sh'
      PLUGIN_NAME="NeoBoot Official (gutosie Master Live)"
      ;;
    "neoboot-965-elsafty")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emil237/neoboot_v9.65/main/iNB_9.65_mod-elsafty.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emil237/neoboot_v9.65/main/iNB_9.65_mod-elsafty.sh -O - | /bin/sh'
      PLUGIN_NAME="NeoBoot v9.65 (Mod ElSafty Edition)"
      ;;
    "neoboot-962")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.62.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.62.sh -O - | /bin/sh'
      PLUGIN_NAME="NeoBoot v9.62 (ElieSat Stable)"
      ;;
    "neoboot-960")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.60.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.60.sh -O - | /bin/sh'
      PLUGIN_NAME="NeoBoot v9.60 (Classic Stable)"
      ;;
    "neoboot-958")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.58-r3.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-9.58-r3.sh -O - | /bin/sh'
      PLUGIN_NAME="NeoBoot v9.58-r3 (Legacy Py2 / Py3)"
      ;;
    "neoboot-e2turk")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-e2turk.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-e2turk.sh -O - | /bin/sh'
      PLUGIN_NAME="NeoBoot E2Turk Mod Edition"
      ;;
    "neoboot-lea")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-lea.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/neoboot/neoboot-lea.sh -O - | /bin/sh'
      PLUGIN_NAME="NeoBoot LEA Special Edition"
      ;;
    "barryallen-emil")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/barryallen/barryallen.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/barryallen/barryallen.sh -O - | /bin/sh'
      PLUGIN_NAME="BarryAllen MultiBoot (Universal EmilNabil Edition)"
      ;;
    "super-backup-images")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/SuperBackupImages/SuperBackupImages.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/SuperBackupImages/SuperBackupImages.sh -O - | /bin/sh'
      PLUGIN_NAME="[Ready Backups Hub] SuperBackupImages (All Images)"
      ;;
    "backup-ready-openatv-76")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/atv-alfa7.6/backup-7.6.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/atv-alfa7.6/backup-7.6.sh -O - | /bin/sh'
      PLUGIN_NAME="[Ready Backup] OpenATV 7.6 Full Tested Backup (ElieSat)"
      ;;
    "backup-ready-openatv-751")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/atv-alfa7.6/backup-7.5.1.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/atv-alfa7.6/backup-7.5.1.sh -O - | /bin/sh'
      PLUGIN_NAME="[Ready Backup] OpenATV 7.5.1 Full Tested Backup (ElieSat)"
      ;;
    "backup-ready-egami-11")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/egami-11/backup.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/egami-11/backup.sh -O - | /bin/sh'
      PLUGIN_NAME="[Ready Backup] EGAMI 11.0 Full Tested Backup (ElieSat)"
      ;;
    "backup-ready-pure2-74")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/pure-7.4/backup.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/pure-7.4/backup.sh -O - | /bin/sh'
      PLUGIN_NAME="[Ready Backup] PurE2 7.4 Full Tested Backup (ElieSat)"
      ;;
    "backup-ready-openatv-settings")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/openatv/openatv-7.5-settings.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/openatv/openatv-7.5-settings.sh -O - | /bin/sh'
      PLUGIN_NAME="[Ready Backup] OpenATV 7.5 Complete Settings & Tweaks Pack"
      ;;
    "backup-jakitaki-pack-hub")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpsettingsMotor/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/AMAJamry/AJPanel/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/MOHAMED19OS/Enigma2_Store/main/SoftCam/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpsettingsMotor/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/AMAJamry/AJPanel/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/MOHAMED19OS/Enigma2_Store/main/SoftCam/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="[JAKITAKI Backup] Full Tested Image Pack (OpenATV / OpenBH / OpenPLi / PurE2)"
      ;;
    "backup-jakitaki-openatv-openbh")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/atv-alfa7.6/backup-7.6.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/kiddac/XStreamity/master/XStreamity/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/images/-/raw/main/atv-alfa7.6/backup-7.6.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/kiddac/XStreamity/master/XStreamity/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="[JAKITAKI Edition] OpenATV / OpenBH Ready Multimedia & ICam Pack"
      ;;
    "backup-pavel-ciefp-hub")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpSettingsDownloader/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpPlugins/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpsettingsMotor/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpSettingsDownloader/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpPlugins/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpsettingsMotor/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="[Pavel Čief Backup] Ciefp Complete Settings, Plugins & MultiSat Pack"
      ;;
    "backup-pavel-ciefp-openpli-atv")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpsettingsMotor/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpOscamEditor/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpPlugins/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpsettingsMotor/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpOscamEditor/main/installer.sh -O - | /bin/sh && wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpPlugins/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="[Pavel Čief Edition] Ciefp OpenPLi / OpenATV Ready Setup & OSCam Pack"
      ;;
    "hbbtv-enigma2")
      API_URL=""
      CMD_OPKG='opkg update && (opkg install enigma2-plugin-extensions-hbbtv-webkit || opkg install enigma2-plugin-extensions-hbbtv || opkg install enigma2-plugin-extensions-openhbbtvbrowser)'
      CMD_DPKG='apt-get update && apt-get install -y enigma2-plugin-extensions-hbbtv'
      PLUGIN_NAME="HbbTV Browser & Interactive TV (WebKit / OpenHbbTV)"
      ;;
    "hasbahca-iptv")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/hasbahca/hasbahca.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/hasbahca/hasbahca.sh -O - | /bin/sh'
      PLUGIN_NAME="HasBahCa IPTV (Live Channels & VOD Updater)"
      ;;
    "acherone-script")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/acherone/acherone.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/acherone/acherone.sh -O - | /bin/sh'
      PLUGIN_NAME="Acherone Script (Acherone Multi-Tool Script)"
      ;;
    "luka-fhd-skin")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/popking159/skins/refs/heads/main/lukaatv/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/popking159/skins/refs/heads/main/lukaatv/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Luka-FHD Skin (OpenATV / EGAMI / PurE2 / OpenSPA)"
      ;;
    "luka-fhd-pli-skin")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/popking159/skins/refs/heads/main/lukapli/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/popking159/skins/refs/heads/main/lukapli/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Luka-FHD Skin (OpenPLi / OpenBH Edition)"
      ;;
    "maxy-pro-fhd-skin")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/popking159/skins/refs/heads/main/maxyatv/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/popking159/skins/refs/heads/main/maxyatv/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="Maxy Pro FHD Skin (OpenATV / EGAMI / PurE2)"
      ;;
    "maxy-pro-fhd-pli-skin")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/maxy-fhd/maxy-fhd-pli.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/maxy-fhd/maxy-fhd-pli.sh -O - | /bin/sh'
      PLUGIN_NAME="Maxy Pro FHD Skin (OpenPLi / OpenBH Edition)"
      ;;
    "e2-biss-key-editor")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/e2Bisskeyseditor/e2Bisskeyseditor.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/e2Bisskeyseditor/e2Bisskeyseditor.sh -O - | /bin/sh'
      PLUGIN_NAME="E2BissKeyEditor (BISS Key Editor)"
      ;;
    "biss-feed-auto-key")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/bissfeedautokey/bissfeedautokey.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/bissfeedautokey/bissfeedautokey.sh -O - | /bin/sh'
      PLUGIN_NAME="BissFeedAutoKey (Automatic BISS Feed Finder)"
      ;;
    "eschcolor")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/ServerColoring/main/fury/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/islam-2412/ServerColoring/main/fury/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="ESChColor (Channel Coloring Plugin)"
      ;;
    "es-iptv-player")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/estalker/estalker.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/estalker/estalker.sh -O - | /bin/sh'
      PLUGIN_NAME="ES IPTV Player (EStalker / ElieSat IPTV)"
      ;;
    "live-score")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/livematch/livematch.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/livematch/livematch.sh -O - | /bin/sh'
      PLUGIN_NAME="Live Score (LiveMatch Football Results)"
      ;;
    "softcam-key-updater")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/softcam-key/Cam-softcam.key-mohamed_os.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/softcam-key/Cam-softcam.key-mohamed_os.sh -O - | /bin/sh'
      PLUGIN_NAME="SoftCam.Key Auto Updater (MOHAMED_OS Universal)"
      ;;
    "pulse-softcam-updater")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/pulsesoftcamupdater/pulsesoftcamupdater.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/pulsesoftcamupdater/pulsesoftcamupdater.sh -O - | /bin/sh'
      PLUGIN_NAME="Pulse SoftCam Key Updater (Plugin GUI)"
      ;;
    "plugins-panel-lululla")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/pluginspanel/pluginspanel.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/pluginspanel/pluginspanel.sh -O - | /bin/sh'
      PLUGIN_NAME="Plugins Panel by Lululla"
      ;;
    "image-teamblue")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse TeamBlue 7.6 directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse TeamBlue 7.6 directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="TeamBlue 7.6 (GigaBlue Official Live)"
      ;;
    "image-satdreamgr")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse SatDreamGR 8 directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse SatDreamGR 8 directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="SatDreamGR 8 (OpenPLi-Core Official Live)"
      ;;
    "image-dreamelite")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse Dream-Elite 7.1 directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse Dream-Elite 7.1 directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="Dream-Elite 7.1 / DEP (Dreambox Official Live)"
      ;;
    "ciefp-sfiles")
      API_URL="https://api.github.com/repos/ciefp/CiefpSfiles/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpSfiles/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpSfiles/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpSfiles (Stalker / Ministra IPTV Player)"
      ;;
    "ciefp-xfiles")
      API_URL="https://api.github.com/repos/ciefp/CiefpXfiles/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpXfiles/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpXfiles/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpXfiles (Xtream Codes IPTV Player)"
      ;;
    "magic-panel-max")
      API_URL="https://api.github.com/repos/Ham-ahmed/M15/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/M15/refs/heads/main/MagicPanelMax-install.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/M15/refs/heads/main/MagicPanelMax-install.sh -O - | /bin/sh'
      PLUGIN_NAME="MagicPanelMax (Hamdy Ahmed v15.2)"
      ;;
    "ciefpsettings-panel")
      API_URL="https://api.github.com/repos/ciefp/CiefpsettingsPanel/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpsettingsPanel/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpsettingsPanel/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpsettingsPanel v7.4 (Channels & Panel)"
      ;;
    "ciefp-e2editor")
      API_URL="https://api.github.com/repos/ciefp/CiefpE2editor/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpE2editor/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpE2editor/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpE2editor (Bouquet & Channel Editor)"
      ;;
    "es-iptvplayer-e2i")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/e2iplayer/e2iplayer-main.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/e2iplayer/e2iplayer-main.sh -O - | /bin/sh'
      PLUGIN_NAME="ES-IPTVPlayer (ElieSat E2iPlayer Edition)"
      ;;
    "es-translator")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/aitranslate/aitranslate.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/aitranslate/aitranslate.sh -O - | /bin/sh'
      PLUGIN_NAME="ES-Translator (ElieSat AiTranslateS)"
      ;;
    "es-my-translator")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/mytranslator/mytranslator.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/mytranslator/mytranslator.sh -O - | /bin/sh'
      PLUGIN_NAME="MyTranslator (ElieSat Subtitle Translator)"
      ;;
    "channel-lingo")
      API_URL="https://api.github.com/repos/Saiedf/ChannelLingo/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Saiedf/ChannelLingo/main/Release/UNIVERSAL/installer_ChannelLingo_auto.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Saiedf/ChannelLingo/main/Release/UNIVERSAL/installer_ChannelLingo_auto.sh -O - | /bin/sh'
      PLUGIN_NAME="ChannelLingo (IET5 Live Whisper AI Translator)"
      ;;
    "channel-tint")
      API_URL="https://api.github.com/repos/Ham-ahmed/3011/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/3011/main/Channel_Tint.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/3011/main/Channel_Tint.sh -O - | /bin/sh'
      PLUGIN_NAME="ChannelTint (Channel Colorizer Pro)"
      ;;
    "enigma-prayer")
      API_URL="https://api.github.com/repos/Ahmadarjan1/EnigmaPlay-Repo/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/enigmaprayer.ipk && (wget -q --no-check-certificate -O /tmp/enigmaprayer.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmaprayer/v1.1.6/enigma2-plugin-extensions-enigmaprayer_1.1.6_all.ipk" || curl -fsSLk -o /tmp/enigmaprayer.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmaprayer/v1.1.6/enigma2-plugin-extensions-enigmaprayer_1.1.6_all.ipk") && opkg install --force-overwrite --force-reinstall /tmp/enigmaprayer.ipk && rm -f /tmp/enigmaprayer.ipk'
      CMD_DPKG='rm -f /tmp/enigmaprayer.ipk && (wget -q --no-check-certificate -O /tmp/enigmaprayer.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmaprayer/v1.1.6/enigma2-plugin-extensions-enigmaprayer_1.1.6_all.ipk" || curl -fsSLk -o /tmp/enigmaprayer.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmaprayer/v1.1.6/enigma2-plugin-extensions-enigmaprayer_1.1.6_all.ipk") && (dpkg -i --force-overwrite /tmp/enigmaprayer.ipk || (mkdir -p /tmp/ep_ext && cd /tmp/ep_ext && ar x /tmp/enigmaprayer.ipk && tar -xzf data.tar.* -C / 2>/dev/null || tar -xJf data.tar.* -C / 2>/dev/null)) && rm -rf /tmp/enigmaprayer.ipk /tmp/ep_ext'
      PLUGIN_NAME="Enigma Prayer (مواقيت الصلاة والأذان والقبلة)"
      ;;
    "enigma-translate")
      API_URL="https://api.github.com/repos/Ahmadarjan1/EnigmaPlay-Repo/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/enigmatranslate.ipk && (wget -q --no-check-certificate -O /tmp/enigmatranslate.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmatranslate/1.0.64.3/enigma2-plugin-extensions-enigmatranslate_1.0.64.3_all.ipk" || curl -fsSLk -o /tmp/enigmatranslate.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmatranslate/1.0.64.3/enigma2-plugin-extensions-enigmatranslate_1.0.64.3_all.ipk") && opkg install --force-overwrite --force-reinstall /tmp/enigmatranslate.ipk && rm -f /tmp/enigmatranslate.ipk'
      CMD_DPKG='rm -f /tmp/enigmatranslate.ipk && (wget -q --no-check-certificate -O /tmp/enigmatranslate.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmatranslate/1.0.64.3/enigma2-plugin-extensions-enigmatranslate_1.0.64.3_all.ipk" || curl -fsSLk -o /tmp/enigmatranslate.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/enigmatranslate/1.0.64.3/enigma2-plugin-extensions-enigmatranslate_1.0.64.3_all.ipk") && (mkdir -p /tmp/et_ext && cd /tmp/et_ext && ar x /tmp/enigmatranslate.ipk && (tar -xzf data.tar.* -C / 2>/dev/null || tar -xJf data.tar.* -C / 2>/dev/null)) && rm -rf /tmp/enigmatranslate.ipk /tmp/et_ext'
      PLUGIN_NAME="Enigma Translate (Live AI & DVB Arabic Translator)"
      ;;
    "enigma-tube")
      API_URL="https://api.github.com/repos/Ahmadarjan1/EnigmaPlay-Repo/commits?per_page=1"
      CMD_OPKG='PY=$(python3 -c '\''import sys; print("%d.%d" % (sys.version_info[0], sys.version_info[1]))'\'' 2>/dev/null || echo "3.12"); case "$(uname -m)" in aarch64|arm64) ARCH="aarch64";; mips*) ARCH="mipsel";; *) ARCH="arm";; esac; URL="https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/e2tube/v2.30.0/python${PY}/${ARCH}/enigma2-plugin-extensions-e2tube_2.30.0_${ARCH}_py${PY}.ipk"; echo "[EnigmaTube] Detected Python $PY | Arch $ARCH"; rm -f /tmp/e2tube.ipk && (wget -q --no-check-certificate -O /tmp/e2tube.ipk "$URL" || curl -fsSLk -o /tmp/e2tube.ipk "$URL") && opkg install --force-overwrite --force-reinstall /tmp/e2tube.ipk && rm -f /tmp/e2tube.ipk'
      CMD_DPKG='PY=$(python3 -c '\''import sys; print("%d.%d" % (sys.version_info[0], sys.version_info[1]))'\'' 2>/dev/null || echo "3.12"); case "$(uname -m)" in aarch64|arm64) ARCH="aarch64";; mips*) ARCH="mipsel";; *) ARCH="arm";; esac; URL="https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/e2tube/v2.30.0/python${PY}/${ARCH}/enigma2-plugin-extensions-e2tube_2.30.0_${ARCH}_py${PY}.ipk"; echo "[EnigmaTube] Detected Python $PY | Arch $ARCH"; rm -f /tmp/e2tube.ipk && (wget -q --no-check-certificate -O /tmp/e2tube.ipk "$URL" || curl -fsSLk -o /tmp/e2tube.ipk "$URL") && mkdir -p /tmp/e2t_ext && cd /tmp/e2t_ext && ar x /tmp/e2tube.ipk && (tar -xzf data.tar.* -C / 2>/dev/null || tar -xJf data.tar.* -C / 2>/dev/null) && rm -rf /tmp/e2tube.ipk /tmp/e2t_ext'
      PLUGIN_NAME="EnigmaTube (e2tube v2.30.0 Free 4K YouTube)"
      ;;
    "obsidian-fhd-skin")
      API_URL="https://api.github.com/repos/dali44g/Obsidian-FHD/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/dali44g/Obsidian-FHD/main/install.sh -O - | sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/dali44g/Obsidian-FHD/main/install.sh -O - | sh'
      PLUGIN_NAME="Obsidian-FHD Skin (1080p OLED Dark Telemetry)"
      ;;
    "simply-sports")
      API_URL="https://api.github.com/repos/Ahmed-Mohammed-Abbas/SimplySports/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplysports/7.4/simplysports_7.4.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplysports/7.4/simplysports_7.4.sh -O - | /bin/sh'
      PLUGIN_NAME="SimplySports v7.4 (Live Matches, Arena & AI Commentary)"
      ;;
    "simply-sports-bar")
      API_URL=""
      CMD_OPKG='rm -f /tmp/simplysportsbar.ipk && (wget -q --no-check-certificate -O /tmp/simplysportsbar.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplysportsbar/1.3.1/enigma2-plugin-extensions-simplysportsbar_1.3.1_all.ipk" || curl -fsSLk -o /tmp/simplysportsbar.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplysportsbar/1.3.1/enigma2-plugin-extensions-simplysportsbar_1.3.1_all.ipk") && opkg install --force-overwrite --force-reinstall /tmp/simplysportsbar.ipk && rm -f /tmp/simplysportsbar.ipk'
      CMD_DPKG='rm -f /tmp/simplysportsbar.ipk && (wget -q --no-check-certificate -O /tmp/simplysportsbar.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplysportsbar/1.3.1/enigma2-plugin-extensions-simplysportsbar_1.3.1_all.ipk" || curl -fsSLk -o /tmp/simplysportsbar.ipk "https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplysportsbar/1.3.1/enigma2-plugin-extensions-simplysportsbar_1.3.1_all.ipk") && mkdir -p /tmp/ssb_ext && cd /tmp/ssb_ext && ar x /tmp/simplysportsbar.ipk && (tar -xzf data.tar.* -C / 2>/dev/null || tar -xJf data.tar.* -C / 2>/dev/null) && rm -rf /tmp/simplysportsbar.ipk /tmp/ssb_ext'
      PLUGIN_NAME="SimplySportsBar (Live Football Ticker Over TV)"
      ;;
    "simply-scores")
      API_URL="https://api.github.com/repos/Ahmed-Mohammed-Abbas/SimplyScores/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ahmed-Mohammed-Abbas/SimplyScores/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ahmed-Mohammed-Abbas/SimplyScores/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="SimplyScores (TikTok Goal Highlights & Live Scores)"
      ;;
    "simply-cams")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplycams/1.0/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/simplycams/1.0/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="SimplyCams (Multi-Emu & Server Config Manager)"
      ;;
    "ultra-stalker")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/k3bora/9.2.2/install.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ahmadarjan1/EnigmaPlay-Repo/main/files/k3bora/9.2.2/install.sh -O - | /bin/sh'
      PLUGIN_NAME="UltraStalker v9.2.2 (Advanced Stalker & VOD Player)"
      ;;
    "global-translate-pro")
      API_URL="https://api.github.com/repos/Ham-ahmed/Globalp/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/Globalp/main/GlobalTranslatePro.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/Globalp/main/GlobalTranslatePro.sh -O - | /bin/sh'
      PLUGIN_NAME="GlobalTranslatePro v5.2 (AI & Multi-Engine Translator)"
      ;;
    "live-channel-posters")
      API_URL="https://api.github.com/repos/Ham-ahmed/LCP/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/LCP/main/LiveChannelPosters.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/LCP/main/LiveChannelPosters.sh -O - | /bin/sh'
      PLUGIN_NAME="LiveChannelPosters (Real-Time Program Posters)"
      ;;
    "sub-extractor-lite")
      API_URL="https://api.github.com/repos/Arian7s/SubExtractorLite/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Arian7s/SubExtractorLite/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Arian7s/SubExtractorLite/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="SubExtractorLite v2.5.1 (DVB & Media Sub Extractor)"
      ;;
    "my-hits")
      API_URL="https://api.github.com/repos/popking159/myhits/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/popking159/myhits/refs/heads/main/myinstaller.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/popking159/myhits/refs/heads/main/myinstaller.sh -O - | /bin/sh'
      PLUGIN_NAME="MyHits (Music, Video Hits & Radio Player)"
      ;;
    "open-cam-view")
      API_URL="https://api.github.com/repos/OliOli2013/OpenCamView-Plugin/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/OliOli2013/OpenCamView-Plugin/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/OliOli2013/OpenCamView-Plugin/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="OpenCamView v2.0.3 (IP Cameras RTSP/ONVIF Viewer)"
      ;;
    "ciefp-satellite-analyzer")
      API_URL="https://api.github.com/repos/ciefp/CiefpSatelliteAnalyzer/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpSatelliteAnalyzer/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpSatelliteAnalyzer/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpSatelliteAnalyzer v1.8 (Satellites & lamedb Analyzer)"
      ;;
    "ciefp-tmdb-search")
      API_URL="https://api.github.com/repos/ciefp/CiefpTMDBSearch/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpTMDBSearch/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpTMDBSearch/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpTMDBSearch v3.0 (Movies, Series & Cast Lookup)"
      ;;
    "ciefp-vibes")
      API_URL="https://api.github.com/repos/ciefp/CiefpVibes/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpVibes/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpVibes/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpVibes v2.9 (Web Radio, Music & Video Streams)"
      ;;
    "ciefp-youtube")
      API_URL="https://api.github.com/repos/ciefp/CiefpYouTube/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpYouTube/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpYouTube/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpYouTube v2.4 (Clean YouTube Player & Playlists)"
      ;;
    "ciefp-channel-history")
      API_URL="https://api.github.com/repos/ciefp/CiefpChannelHistory/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpChannelHistory/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpChannelHistory/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpChannelHistory v1.1 (Quick Recall & History)"
      ;;
    "ciefp-rotten-tomatoes")
      API_URL="https://api.github.com/repos/ciefp/CiefpRottenTomatoes/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpRottenTomatoes/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpRottenTomatoes/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpRottenTomatoes v1.5 (Movies Ratings & Reviews)"
      ;;
    "ciefp-kingsat")
      API_URL="https://api.github.com/repos/ciefp/CiefpKingSat/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpKingSat/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpKingSat/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpKingSat v2.2 (Live KingOfSat Feeds & Updates)"
      ;;
    "ciefp-srt-player")
      API_URL="https://api.github.com/repos/ciefp/CiefpSRTplayer/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpSRTplayer/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpSRTplayer/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpSRTplayer v1.2 (External SRT Subtitle Overlay)"
      ;;
    "ciefp-video-player")
      API_URL="https://api.github.com/repos/ciefp/CiefpVideoPlayer/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpVideoPlayer/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpVideoPlayer/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpVideoPlayer v1.9 (Local & Network Media Player)"
      ;;
    "ciefp-easy-setup")
      API_URL="https://api.github.com/repos/ciefp/CiefpEasySetup/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpEasySetup/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpEasySetup/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpEasySetup v3.4 (One-Click Receiver Configurator)"
      ;;
    "ciefp-bootlogo")
      API_URL="https://api.github.com/repos/ciefp/CiefpBootlogo/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpBootlogo/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpBootlogo/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpBootlogo (4K Bootlogo Switcher & Gallery)"
      ;;
    "ciefp-signal-info")
      API_URL="https://api.github.com/repos/ciefp/CiefpSignalInfo/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpSignalInfo/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/ciefp/CiefpSignalInfo/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="CiefpSignalInfo (Precision SNR/AGC/BER Meter)"
      ;;
    "image-openvision")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse OpenVision directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse OpenVision directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="OpenVision 13.1 / 12.2 (Live — 300+ Boxes)"
      ;;
    "image-novaler")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse Novaler OS directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse Novaler OS directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="Novaler OS & 4K Multi-Image Hub (Live Builds & Backups)"
      ;;
    "image-newnigma2")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse Newnigma2 directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse Newnigma2 directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="Newnigma2 Weekly OE2.5 / OE2.6 (Dreambox Live)"
      ;;
    "image-areadeltasat")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse AreaDeltaSat directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse AreaDeltaSat directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="AreaDeltaSat 10.3 (Live Multi-Box ZIP)"
      ;;
    "image-corvoboys")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse CorvoBoys directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse CorvoBoys directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="CorvoBoys 08 & Tested Backups (Live)"
      ;;
    "image-nonsolosat")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse NonSoloSat directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse NonSoloSat directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="NonSoloSat 33 Py3 & Backups (Live)"
      ;;
    "image-cobralibero")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse CobraLiberoSat directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse CobraLiberoSat directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="CobraLiberoSat 9.0 & Backups (Live)"
      ;;
    "image-satlodge")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse SatLodge 9.0 directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse SatLodge 9.0 directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="SatLodge 9.0 Team Image (Live)"
      ;;
    "image-defineos")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse Define OS directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse Define OS directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="Define OS / Gazal / Densy Linux (Dual-OS Live)"
      ;;
    "image-neutrino")
      API_URL=""
      CMD_OPKG='echo "[mizou1984] Browse Neutrino Tangos directly inside mizou1984 Store -> Images"'
      CMD_DPKG='echo "[mizou1984] Browse Neutrino Tangos directly inside mizou1984 Store -> Images"'
      PLUGIN_NAME="Neutrino / Tangos Linux TV OS (Live)"
      ;;
    "skybluestore-elfatlawi")
      API_URL="https://api.github.com/repos/tarek1902/SkyBlueStore/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/tarek1902/SkyBlueStore/main/install-skybluestore.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/tarek1902/SkyBlueStore/main/install-skybluestore.sh -O - | /bin/sh'
      PLUGIN_NAME="Sky Blue Store (محمد الفتلاوي)"
      ;;
    "mohamed-store")
      API_URL="https://api.github.com/repos/tarek1902/MohamedStore/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/tarek1902/MohamedStore/main/install.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/tarek1902/MohamedStore/main/install.sh -O - | /bin/sh'
      PLUGIN_NAME="Mohamed Store (Tarek-panel)"
      ;;
    "emil-remove-panel")
      API_URL="https://api.github.com/repos/emilnabil/download-plugins/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/EmilRemovePackage/EmilRemovePackage.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/EmilRemovePackage/EmilRemovePackage.sh -O - | /bin/sh'
      PLUGIN_NAME="Emil Remove Panel"
      ;;
    "emil-panel-pro")
      API_URL="https://api.github.com/repos/emilnabil/download-plugins/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/EmilPanelPro/emilpanelpro.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/EmilPanelPro/emilpanelpro.sh -O - | /bin/sh'
      PLUGIN_NAME="Emil Panel Pro"
      ;;
    "mizou-screenshot")
      API_URL="https://api.github.com/repos/mizouh1984/MizouScreenShot-Enigma2/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/mizouh1984/MizouScreenShot-Enigma2/main/install.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/mizouh1984/MizouScreenShot-Enigma2/main/install.sh -O - | /bin/sh'
      PLUGIN_NAME="MizouScreenShot (Enigma2)"
      ;;
    "alternative-softcam-manager")
      API_URL="https://api.github.com/repos/Saiedf/alternativesoftcammanager/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Saiedf/alternativesoftcammanager/main/installer_alternativesoftcammanager_auto.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Saiedf/alternativesoftcammanager/main/installer_alternativesoftcammanager_auto.sh -O - | /bin/sh'
      PLUGIN_NAME="Alternative SoftCam Manager"
      ;;
    "azkar-almuslim")
      API_URL="https://api.github.com/repos/emil237/plugins/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/azkar.tar.gz && (wget -q "--no-check-certificate" -O /tmp/azkar.tar.gz https://raw.githubusercontent.com/emil237/plugins/main/azkar-almuslim_v1.1_all_by_bahaa.tar.gz || curl -fsSLk -o /tmp/azkar.tar.gz https://raw.githubusercontent.com/emil237/plugins/main/azkar-almuslim_v1.1_all_by_bahaa.tar.gz) && tar -xzf /tmp/azkar.tar.gz -C / && rm -f /tmp/azkar.tar.gz'
      CMD_DPKG='rm -f /tmp/azkar.tar.gz && (wget -q "--no-check-certificate" -O /tmp/azkar.tar.gz https://raw.githubusercontent.com/emil237/plugins/main/azkar-almuslim_v1.1_all_by_bahaa.tar.gz || curl -fsSLk -o /tmp/azkar.tar.gz https://raw.githubusercontent.com/emil237/plugins/main/azkar-almuslim_v1.1_all_by_bahaa.tar.gz) && tar -xzf /tmp/azkar.tar.gz -C / && rm -f /tmp/azkar.tar.gz'
      PLUGIN_NAME="إذكار المسلم (Azkar AlMuslim)"
      ;;
    "hisn-almuslim")
      API_URL="https://api.github.com/repos/emilnabil/download-plugins/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/hisnmuslim/hisnmuslim.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/hisnmuslim/hisnmuslim.sh -O - | /bin/sh'
      PLUGIN_NAME="حصن المسلم (Hisn AlMuslim)"
      ;;
    "ipaudiopro-tarek")
      API_URL="https://api.github.com/repos/tarek1902/IPAudioPro/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/tarek1902/IPAudioPro/main/IPAudioPro-v2.0.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/tarek1902/IPAudioPro/main/IPAudioPro-v2.0.sh -O - | /bin/sh'
      PLUGIN_NAME="IPAudio Pro v2.0 (Tarek Edition)"
      ;;
    "ipaudiopro-zkhadiri")
      API_URL="https://api.github.com/repos/zKhadiri/IPAudioPro-Releases-/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/zKhadiri/IPAudioPro-Releases-/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/zKhadiri/IPAudioPro-Releases-/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="IPAudio Pro Official (zKhadiri Releases)"
      ;;
    "ipaudiopro-meggi")
      API_URL="https://api.github.com/repos/meggi444/IPAudioPro-Releases-/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/meggi444/IPAudioPro-Releases-/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/meggi444/IPAudioPro-Releases-/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="IPAudio Pro Universal (Meggi444)"
      ;;
    "supcam-oscam-11991")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/2711/main/supcam--oscam_11991-r802.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/2711/main/supcam--oscam_11991-r802.sh -O - | /bin/sh'
      PLUGIN_NAME="SupCam + OSCam 11991-r802 (Ham-ahmed)"
      ;;
    "supcam-oscam-11725")
      API_URL=""
      CMD_OPKG='rm -f /tmp/supcam.ipk && wget -q "--no-check-certificate" -O /tmp/supcam.ipk https://raw.githubusercontent.com/emil237/Cam_Emulator/main/enigma2-plugin-softcams-supcam-oscam_11725-emu-r798_all.ipk && opkg install --force-overwrite --force-reinstall /tmp/supcam.ipk && rm -f /tmp/supcam.ipk'
      CMD_DPKG='rm -f /tmp/supcam.deb && wget -q "--no-check-certificate" -O /tmp/supcam.deb https://raw.githubusercontent.com/emil237/Cam_Emulator/main/enigma2-plugin-softcams-supcam-oscam_11725-emu-r798_all.deb && dpkg -i --force-overwrite /tmp/supcam.deb && apt-get -f install -y && rm -f /tmp/supcam.deb'
      PLUGIN_NAME="SupCam + OSCam 11725-r798 (Emil IPK)"
      ;;
    "supcam-ncam-mohamed")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/supcam-ncam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/supcam-ncam.sh -O - | /bin/sh'
      PLUGIN_NAME="SupCam + NCam Universal (MOHAMED_OS)"
      ;;
    "ultracam-oscam-11991")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/2711/main/ultracam--oscam_11991-r802.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/2711/main/ultracam--oscam_11991-r802.sh -O - | /bin/sh'
      PLUGIN_NAME="UltraCam + OSCam 11991-r802 (Ham-ahmed)"
      ;;
    "ultracam-classic-ipk")
      API_URL=""
      CMD_OPKG='rm -f /tmp/ultracam.ipk && wget -q "--no-check-certificate" -O /tmp/ultracam.ipk https://raw.githubusercontent.com/emil237/Cam_Emulator/main/enigma2-plugin-softcams-ultracam_1.0_all.ipk && opkg install --force-overwrite --force-reinstall /tmp/ultracam.ipk && rm -f /tmp/ultracam.ipk'
      CMD_DPKG='rm -f /tmp/ultracam.deb && wget -q "--no-check-certificate" -O /tmp/ultracam.deb https://raw.githubusercontent.com/emil237/Cam_Emulator/main/enigma2-plugin-softcams-ultracam_1.0_all.deb && dpkg -i --force-overwrite /tmp/ultracam.deb && apt-get -f install -y && rm -f /tmp/ultracam.deb'
      PLUGIN_NAME="UltraCam v1.0 Official Package (IPK/DEB)"
      ;;
    "ultracam-ncam-mohamed")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ultracam-ncam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/ultracam-ncam.sh -O - | /bin/sh'
      PLUGIN_NAME="UltraCam + NCam Universal (MOHAMED_OS)"
      ;;
    "powercam-oscam-11991")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/2711/main/powercam-oscam_11991-emu-r802.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/2711/main/powercam-oscam_11991-emu-r802.sh -O - | /bin/sh'
      PLUGIN_NAME="PowerCam + OSCam 11991-emu-r802 (Ham-ahmed)"
      ;;
    "powercam-30-ipk")
      API_URL=""
      CMD_OPKG='rm -f /tmp/powercam.ipk && wget -q "--no-check-certificate" -O /tmp/powercam.ipk https://raw.githubusercontent.com/emil237/Cam_Emulator/main/enigma2-plugin-softcams-powercam_3.0_all.ipk && opkg install --force-overwrite --force-reinstall /tmp/powercam.ipk && rm -f /tmp/powercam.ipk'
      CMD_DPKG='rm -f /tmp/powercam.deb && wget -q "--no-check-certificate" -O /tmp/powercam.deb https://raw.githubusercontent.com/emil237/Cam_Emulator/main/enigma2-plugin-softcams-powercam_3.0_all.deb && dpkg -i --force-overwrite /tmp/powercam.deb && apt-get -f install -y && rm -f /tmp/powercam.deb'
      PLUGIN_NAME="PowerCam v3.0 Official Package (IPK/DEB)"
      ;;
    "powercam-ncam-mohamed")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/powercam-ncam.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/softcams/-/raw/main/mohamed-os/powercam-ncam.sh -O - | /bin/sh'
      PLUGIN_NAME="PowerCam + NCam Universal (MOHAMED_OS)"
      ;;
    "tivimate-e2")
      API_URL="https://api.github.com/repos/opesboy/TiviMateE2/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/opesboy/TiviMateE2/main/install.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/opesboy/TiviMateE2/main/install.sh -O - | /bin/sh'
      PLUGIN_NAME="TiviMateE2 Player v1.0.50"
      ;;
    "tv-garden")
      API_URL="https://api.github.com/repos/OwnerPlugins/TVGarden/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/OwnerPlugins/TVGarden/main/installer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/OwnerPlugins/TVGarden/main/installer.sh -O - | /bin/sh'
      PLUGIN_NAME="TV Garden v3.0 (World Live TV)"
      ;;
    "tsmedia-e2")
      API_URL="https://api.github.com/repos/emil237/plugins/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/tsmedia_all.ipk && (wget -q "--no-check-certificate" -O /tmp/tsmedia_all.ipk https://raw.githubusercontent.com/emil237/plugins/main/tsmedia_all.ipk || curl -fsSLk -o /tmp/tsmedia_all.ipk https://raw.githubusercontent.com/emil237/plugins/main/tsmedia_all.ipk) && opkg install --force-overwrite --force-reinstall /tmp/tsmedia_all.ipk && rm -f /tmp/tsmedia_all.ipk'
      CMD_DPKG='rm -rf /tmp/tsmedia_unpack && mkdir -p /tmp/tsmedia_unpack && (wget -q "--no-check-certificate" -O /tmp/tsmedia_unpack/p.ipk https://raw.githubusercontent.com/emil237/plugins/main/tsmedia_all.ipk || curl -fsSLk -o /tmp/tsmedia_unpack/p.ipk https://raw.githubusercontent.com/emil237/plugins/main/tsmedia_all.ipk) && (cd /tmp/tsmedia_unpack && ar -x p.ipk && tar -xf data.tar.* -C /) && rm -rf /tmp/tsmedia_unpack'
      PLUGIN_NAME="TSmedia Media Center (All Images)"
      ;;
    "e2kodi")
      API_URL=""
      CMD_OPKG='python3 -c "import re,urllib.request,os,subprocess; tx=urllib.request.urlopen('\''https://j00zek.github.io/eeRepo/Packages'\'',timeout=15).read().decode('\''utf-8'\'','\''ignore'\''); iv=open('\''/etc/image-version'\'').read().lower() if os.path.exists('\''/etc/image-version'\'') else '\'''\''; import sys; pv=sys.version_info; k='\''openpli-scarthgap'\'' if '\''openpli'\'' in iv else ('\''atv8-py314'\'' if (pv[0]==3 and pv[1]>=14) or '\''8.0'\'' in iv else ('\''atv76-hyperionx2'\'' if '\''7.6'\'' in iv or '\''hyperion'\'' in iv else '\''atv751-atv74'\'')); m=re.search(r'\''Filename:\\s*(enigma2-plugin-extensions--j00zeks-e2kodi-'\''+k+r'\''_[^\\s]+\\.ipk)'\'',tx); fn=m.group(1) if m else re.search(r'\''Filename:\\s*(enigma2-plugin-extensions--j00zeks-e2kodi-[^\\s]+\\.ipk)'\'',tx).group(1); url='\''https://j00zek.github.io/eeRepo/'\''+fn; print('\''[mizou1984] Downloading:'\'',url); urllib.request.urlretrieve(url,'\''/tmp/e2kodi.ipk'\''); rc=subprocess.call(['\''opkg'\'','\''install'\'','\''--force-overwrite'\'','\''/tmp/e2kodi.ipk'\'']); os.remove('\''/tmp/e2kodi.ipk'\''); sys.exit(rc)"'
      CMD_DPKG='echo "[mizou1984] E2Kodi eeRepo packages require an opkg Python 3 image (OpenATV / OpenPLi / Hyperion)." && exit 1'
      PLUGIN_NAME="E2Kodi Media Player (j00zek eeRepo)"
      ;;
    "e2iplayer-mohamed19os")
      API_URL="https://api.github.com/repos/MOHAMED19OS/Install_E2I/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/MOHAMED19OS/Install_E2I/main/online-setup.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/MOHAMED19OS/Install_E2I/main/online-setup.sh -O - | /bin/sh'
      PLUGIN_NAME="E2iPlayer (MOHAMED19OS Official)"
      ;;
    "e2iplayer-oe-mirrors")
      API_URL="https://api.github.com/repos/oe-mirrors/e2iplayer/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/oe-mirrors/e2iplayer/python3/e2iplayer_install.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/oe-mirrors/e2iplayer/python3/e2iplayer_install.sh -O - | /bin/sh'
      PLUGIN_NAME="E2iPlayer (OE-Mirrors Python 3)"
      ;;
    "e2iplayer-biko73")
      API_URL="https://api.github.com/repos/biko-73/E2IPlayer/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/biko-73/E2IPlayer/main/installer_E2.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/biko-73/E2IPlayer/main/installer_E2.sh -O - | /bin/sh'
      PLUGIN_NAME="E2iPlayer (Biko-73 Edition)"
      ;;
    "e2iplayer-zadmario")
      API_URL="https://gitlab.com/api/v4/projects/zadmario%2Fe2iplayer/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/zadmario/e2iplayer/-/raw/master/install-e2iplayer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/zadmario/e2iplayer/-/raw/master/install-e2iplayer.sh -O - | /bin/sh'
      PLUGIN_NAME="E2iPlayer (ZadMario Official)"
      ;;
    "e2iplayer-maxbambi")
      API_URL="https://gitlab.com/api/v4/projects/maxbambi%2Fe2iplayer/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/maxbambi/e2iplayer/-/raw/master/install-e2iplayer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/maxbambi/e2iplayer/-/raw/master/install-e2iplayer.sh -O - | /bin/sh'
      PLUGIN_NAME="E2iPlayer (MaxBambi Edition)"
      ;;
    "e2iplayer-angelheart")
      API_URL="https://api.github.com/repos/angelheart150/My_e2iplayer_hosts/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://github.com/angelheart150/My_e2iplayer_hosts/raw/main/install-e2iplayer-update-hosts.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://github.com/angelheart150/My_e2iplayer_hosts/raw/main/install-e2iplayer-update-hosts.sh -O - | /bin/sh'
      PLUGIN_NAME="E2iPlayer (AngelHeart Arabic Hosts)"
      ;;
    "e2iplayer-emil237")
      API_URL="https://api.github.com/repos/emil237/iptvplayer/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emil237/iptvplayer/main/iptvinstaller.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emil237/iptvplayer/main/iptvinstaller.sh -O - | /bin/sh'
      PLUGIN_NAME="E2iPlayer / IPTVPlayer (Emil237)"
      ;;
    "e2iplayer-eliesat-oem")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fextensions/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/e2iplayer-oem/e2iplayer.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/extensions/-/raw/main/e2iplayer-oem/e2iplayer.sh -O - | /bin/sh'
      PLUGIN_NAME="E2iPlayer (ElieSat OEM Edition)"
      ;;
    "cineview-fhd")
      API_URL="https://api.github.com/repos/emilnabil/download-plugins/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/skin-cineview/CineView.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emilnabil/download-plugins/main/skin-cineview/CineView.sh -O - | /bin/sh'
      PLUGIN_NAME="CinemaView FHD (CineView MLA)"
      ;;
    "red-knight-fhd")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fskins/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/red-knight-fhd/red-knight-fhd.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/red-knight-fhd/red-knight-fhd.sh -O - | /bin/sh'
      PLUGIN_NAME="Red Knight FHD"
      ;;
    "artemis-fhd-eliesat")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fskins/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/artemis/artemis.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/all/artemis/artemis.sh -O - | /bin/sh'
      PLUGIN_NAME="Artemis FHD v6.3 (ElieSat Universal)"
      ;;
    "artemis-fhd-dragon")
      API_URL="https://api.github.com/repos/emil237/skins-openatv/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emil237/skins-openatv/main/skins-artemis-mod-dragon_8.5.poster.backdrop.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/emil237/skins-openatv/main/skins-artemis-mod-dragon_8.5.poster.backdrop.sh -O - | /bin/sh'
      PLUGIN_NAME="Artemis FHD Mod Dragon v8.5"
      ;;
    "artemis-fhd-vuplus7")
      API_URL=""
      CMD_OPKG='rm -f /tmp/artemis_vu7.ipk && wget -q "--no-check-certificate" -O /tmp/artemis_vu7.ipk https://raw.githubusercontent.com/emil237/skins-openatv/main/skin-artemis_By-Vuplus7_all.ipk && opkg install --force-overwrite --force-reinstall /tmp/artemis_vu7.ipk && rm -f /tmp/artemis_vu7.ipk'
      CMD_DPKG='rm -rf /tmp/artemis_vu7 && mkdir -p /tmp/artemis_vu7 && wget -q "--no-check-certificate" -O /tmp/artemis_vu7/s.ipk https://raw.githubusercontent.com/emil237/skins-openatv/main/skin-artemis_By-Vuplus7_all.ipk && (cd /tmp/artemis_vu7 && ar -x s.ipk && tar -xf data.tar.* -C /) && rm -rf /tmp/artemis_vu7'
      PLUGIN_NAME="Artemis FHD (Vuplus7 OpenATV)"
      ;;
    "artemis-fhd-pli")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/pli/artemisfhd-x-mod-h.ahmed-2.0.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/pli/artemisfhd-x-mod-h.ahmed-2.0.sh -O - | /bin/sh'
      PLUGIN_NAME="Artemis FHD X-Mod H.Ahmed (OpenPLi)"
      ;;
    "mx-live-fhd-ham")
      API_URL="https://api.github.com/repos/Ham-ahmed/mx/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/mx/main/Mxlive.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://raw.githubusercontent.com/Ham-ahmed/mx/main/Mxlive.sh -O - | /bin/sh'
      PLUGIN_NAME="MX Live FHD (Hamdy Ahmed Mod)"
      ;;
    "mx-live-fhd-obh")
      API_URL=""
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/obh/obh-mx-livefhd-2.0.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/obh/obh-mx-livefhd-2.0.sh -O - | /bin/sh'
      PLUGIN_NAME="MX Live FHD v2.0 (OpenBH)"
      ;;
    "mx-slim-fhd-obh")
      API_URL=""
      CMD_OPKG='rm -f /tmp/mxslim.ipk && wget -q "--no-check-certificate" -O /tmp/mxslim.ipk https://feeds.openbh.net/5.6/sf8008/all/enigma2-plugin-skins-mxslimlinenp_3.0+git529+26cb3cf6+26cb3cf41c-r3.7_all.ipk && opkg install --force-overwrite --force-depends /tmp/mxslim.ipk && rm -f /tmp/mxslim.ipk'
      CMD_DPKG='rm -rf /tmp/mxslim_u && mkdir -p /tmp/mxslim_u && wget -q "--no-check-certificate" -O /tmp/mxslim_u/s.ipk https://feeds.openbh.net/5.6/sf8008/all/enigma2-plugin-skins-mxslimlinenp_3.0+git529+26cb3cf6+26cb3cf41c-r3.7_all.ipk && (cd /tmp/mxslim_u && ar -x s.ipk && tar -xf data.tar.* -C /) && rm -rf /tmp/mxslim_u'
      PLUGIN_NAME="MX Slim Line NP v3.0 FHD"
      ;;
    "mx-slim-fhd-ashawky")
      API_URL=""
      CMD_OPKG='rm -f /tmp/mxslim_as.tar.gz && wget -q "--no-check-certificate" -O /tmp/mxslim_as.tar.gz https://gitlab.com/eliesat/skins/-/raw/main/obh/mx-slim-ashawky-1.0.tar.gz && tar -xzf /tmp/mxslim_as.tar.gz -C / && rm -f /tmp/mxslim_as.tar.gz'
      CMD_DPKG='rm -f /tmp/mxslim_as.tar.gz && wget -q "--no-check-certificate" -O /tmp/mxslim_as.tar.gz https://gitlab.com/eliesat/skins/-/raw/main/obh/mx-slim-ashawky-1.0.tar.gz && tar -xzf /tmp/mxslim_as.tar.gz -C / && rm -f /tmp/mxslim_as.tar.gz'
      PLUGIN_NAME="MX Slim FHD (A.Shawky Mod)"
      ;;
    "mx-prio-fhd")
      API_URL="https://api.github.com/repos/emil237/skins-enigma2/commits?per_page=1"
      CMD_OPKG='rm -f /tmp/mxprio.tar.gz && wget -q "--no-check-certificate" -O /tmp/mxprio.tar.gz https://raw.githubusercontent.com/emil237/skins-enigma2/main/oph/Mx-PrioFHD-xtra_mod-HAhmed.tar.gz && tar -xzf /tmp/mxprio.tar.gz -C / && rm -f /tmp/mxprio.tar.gz'
      CMD_DPKG='rm -f /tmp/mxprio.tar.gz && wget -q "--no-check-certificate" -O /tmp/mxprio.tar.gz https://raw.githubusercontent.com/emil237/skins-enigma2/main/oph/Mx-PrioFHD-xtra_mod-HAhmed.tar.gz && tar -xzf /tmp/mxprio.tar.gz -C / && rm -f /tmp/mxprio.tar.gz'
      PLUGIN_NAME="MX Prio FHD (H.Ahmed Xtra Mod)"
      ;;
    "youvix-px-fhd")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fskins/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/openvix/youvix-px-mod-hamdy.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/openvix/youvix-px-mod-hamdy.sh -O - | /bin/sh'
      PLUGIN_NAME="YouViX PX FHD (Hamdy Mod)"
      ;;
    "youvix-xe-fhd")
      API_URL="https://gitlab.com/api/v4/projects/eliesat%2Fskins/repository/commits?per_page=1"
      CMD_OPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/openvix/youvix-xe-mod-hamdy.sh -O - | /bin/sh'
      CMD_DPKG='wget -q "--no-check-certificate" https://gitlab.com/eliesat/skins/-/raw/main/openvix/youvix-xe-mod-hamdy.sh -O - | /bin/sh'
      PLUGIN_NAME="YouViX XE FHD (Hamdy Mod)"
      ;;
    "blackspa-fhd")
      API_URL=""
      CMD_OPKG='ARCH=$(uname -m); if echo "$ARCH" | grep -qiE "mips"; then BASE="https://openspa.webhop.info/feeds/8.6/vuduo2/mips32el"; SFX="mips32el"; else BASE="https://openspa.webhop.info/feeds/8.6/sf8008/cortexa15hf-neon-vfpv4"; SFX="cortexa15hf-neon-vfpv4"; fi; mkdir -p /tmp/bspa && for P in "components-jrlg_1.1+git0+692385a83b-r0_${SFX}.ipk" "openspa-components_1.2+git0+692385a83b-r0_${SFX}.ipk" "enigma2-plugin-extensions-blackspapanel_1.1+git0+692385a83b-r0_${SFX}.ipk" "enigma2-plugin-extensions-spametrixjr_1.1+git0+692385a83b-r0_${SFX}.ipk" "enigma2-plugin-skins-blackspa1080_1.1+git0+692385a83b-r0_${SFX}.ipk"; do wget -q "--no-check-certificate" -O "/tmp/bspa/$P" "$BASE/$P"; done && opkg install --force-overwrite --force-depends --force-architecture /tmp/bspa/*.ipk && rm -rf /tmp/bspa'
      CMD_DPKG='echo "[mizou1984] BlackSPA FHD requires an opkg Enigma2 image (OpenSPA recommended)." && exit 1'
      PLUGIN_NAME="BlackSPA FHD 1080 (OpenSPA Official)"
      ;;
    "openplus-hd-raed")
      API_URL=""
      CMD_OPKG='rm -f /tmp/openplus_raed.ipk && wget -q "--no-check-certificate" -O /tmp/openplus_raed.ipk https://raw.githubusercontent.com/emil237/skins-openatv/main/Skin-OpenPlusHD-MOD-By-RAED.ipk && opkg install --force-overwrite --force-depends /tmp/openplus_raed.ipk && rm -f /tmp/openplus_raed.ipk'
      CMD_DPKG='rm -rf /tmp/op_raed && mkdir -p /tmp/op_raed && wget -q "--no-check-certificate" -O /tmp/op_raed/s.ipk https://raw.githubusercontent.com/emil237/skins-openatv/main/Skin-OpenPlusHD-MOD-By-RAED.ipk && (cd /tmp/op_raed && ar -x s.ipk && tar -xf data.tar.* -C /) && rm -rf /tmp/op_raed'
      PLUGIN_NAME="OpenPlus FHD Mod by RAED"
      ;;
    "openplus-1080-openspa")
      API_URL=""
      CMD_OPKG='ARCH=$(uname -m); if echo "$ARCH" | grep -qiE "mips"; then BASE="https://openspa.webhop.info/feeds/8.6/vuduo2/mips32el"; SFX="mips32el"; else BASE="https://openspa.webhop.info/feeds/8.6/sf8008/cortexa15hf-neon-vfpv4"; SFX="cortexa15hf-neon-vfpv4"; fi; mkdir -p /tmp/op1080 && for P in "components-jrlg_1.1+git0+692385a83b-r0_${SFX}.ipk" "openspa-components_1.2+git0+692385a83b-r0_${SFX}.ipk" "enigma2-plugin-extensions-openplusskinpanel_1.0+git0+692385a83b-r0_${SFX}.ipk" "enigma2-plugin-skins-openplus1080_1.0+git0+692385a83b-r0_${SFX}.ipk"; do wget -q "--no-check-certificate" -O "/tmp/op1080/$P" "$BASE/$P"; done && opkg install --force-overwrite --force-depends --force-architecture /tmp/op1080/*.ipk && rm -rf /tmp/op1080'
      CMD_DPKG='echo "[mizou1984] OpenPlus 1080 requires an opkg Enigma2 image (OpenSPA recommended)." && exit 1'
      PLUGIN_NAME="OpenPlus 1080 FHD (OpenSPA Official)"
      ;;
    *)
      continue
      ;;
  esac

  if [ -z "$API_URL" ]; then
    continue
  fi

  REMOTE_SHA=$(wget -q --no-check-certificate -U "mizou1984-e2-updater/6.4.0" -O - "$API_URL" 2>/dev/null | grep -oE '"(sha|short_id)"[[:space:]]*:[[:space:]]*"[0-9a-f]+"' | head -n 1 | sed -E 's/.*"([0-9a-f]+)"/\1/' | cut -c1-12)

  if [ -z "$REMOTE_SHA" ]; then
    log "Skipping $PLUGIN_NAME (official source temporarily unreachable)"
    continue
  fi

  LOCAL_SHA=$(grep "^$PLUGIN_ID=" "$SHA_DB" 2>/dev/null | cut -d'=' -f2)

  if [ "$REMOTE_SHA" != "$LOCAL_SHA" ]; then
    log "New upstream update for $PLUGIN_NAME ($LOCAL_SHA -> $REMOTE_SHA). Updating automatically..."
    if [ "$PKG_MGR" = "dpkg" ]; then
      apt-get update -y >/dev/null 2>&1
      sh -c "$CMD_DPKG" >> "$LOG_FILE" 2>&1
    else
      opkg update >/dev/null 2>&1
      sh -c "$CMD_OPKG" >> "$LOG_FILE" 2>&1
    fi

    grep -v "^$PLUGIN_ID=" "$SHA_DB" > "$SHA_DB.tmp" 2>/dev/null || true
    echo "$PLUGIN_ID=$REMOTE_SHA" >> "$SHA_DB.tmp"
    mv "$SHA_DB.tmp" "$SHA_DB"
    UPDATED_ANY=1
    log "Updated $PLUGIN_NAME to upstream $REMOTE_SHA."
  else
    log "$PLUGIN_NAME is up-to-date ($REMOTE_SHA)."
  fi
done < "$INSTALLED_FILE"

if [ "$UPDATED_ANY" -eq 1 ]; then
  log "Upstream updates completed successfully."
  if [ "$1" = "--restart" ]; then
    sync
    if [ "$PKG_MGR" = "dpkg" ]; then
      systemctl restart enigma2
    else
      killall -9 enigma2
    fi
  fi
else
  log "All tracked plugins are up-to-date."
fi

exit 0

EOF_MIZOU1984_UPDATER

chmod 644 "$PLUGIN_DIR/__init__.py" "$PLUGIN_DIR/plugin.py" "$PLUGIN_DIR/plugin.png" "$STATE_DIR/store_version.txt"
chmod 755 "$PLUGIN_DIR/auto_updater.sh"

# Purge any stale bytecode & pre-compile fresh plugin.py
rm -rf "$PLUGIN_DIR/__pycache__" "$PLUGIN_DIR"/*.pyc "$PLUGIN_DIR"/*.pyo 2>/dev/null || true
if command -v python3 >/dev/null 2>&1; then
  python3 -m py_compile "$PLUGIN_DIR/plugin.py" 2>/dev/null || true
elif command -v python >/dev/null 2>&1; then
  python -m py_compile "$PLUGIN_DIR/plugin.py" 2>/dev/null || true
fi

# Mirror to /usr/lib64 only if it is a separate non-symlink Enigma2 plugin directory
if [ -d "/usr/lib64/enigma2/python/Plugins/Extensions" ] && [ ! -L "/usr/lib64" ] && [ "$(readlink -f /usr/lib64/enigma2/python/Plugins/Extensions 2>/dev/null)" != "$(readlink -f /usr/lib/enigma2/python/Plugins/Extensions 2>/dev/null)" ]; then
  cp -a "$PLUGIN_DIR" "$PLUGIN_DIR64" 2>/dev/null || true
fi

# Sync opkg status version if originally installed via .ipk
if [ -f /var/lib/opkg/status ] && grep -q "Package: enigma2-plugin-extensions-mizou1984store" /var/lib/opkg/status 2>/dev/null; then
  awk '/^Package: enigma2-plugin-extensions-mizou1984store$/{f=1} f&&/^Version:/{$0="Version: 6.4.0"; f=0} {print}' /var/lib/opkg/status > /tmp/opkg_status.mizou && mv -f /tmp/opkg_status.mizou /var/lib/opkg/status 2>/dev/null || true
fi

# Configure automatic background Store & Plugin updates via Enigma2 Cron
CRON_DIR="/etc/cron/crontabs"
[ -d "/var/spool/cron/crontabs" ] && CRON_DIR="/var/spool/cron/crontabs"
mkdir -p "$CRON_DIR"
CRON_FILE="$CRON_DIR/root"
touch "$CRON_FILE"

grep -v "Mizou1984Store/auto_updater.sh" "$CRON_FILE" > "$CRON_FILE.tmp" 2>/dev/null || true
echo "0 4 * * * /usr/lib/enigma2/python/Plugins/Extensions/Mizou1984Store/auto_updater.sh >/dev/null 2>&1" >> "$CRON_FILE.tmp"
mv "$CRON_FILE.tmp" "$CRON_FILE"
chmod 600 "$CRON_FILE"

if command -v crond >/dev/null 2>&1; then
  pidof crond >/dev/null 2>&1 || crond -c "$CRON_DIR"
fi

INSTALLED_VER=$(awk -F'"' '/^PLUGIN_VERSION = /{print $2; exit}' "$PLUGIN_DIR/plugin.py" 2>/dev/null)
echo "[mizou1984] Verified installed version: v${INSTALLED_VER:-6.4.0}"
echo "[mizou1984] Auto-Updater scheduled: 0 4 * * *"

if [ "$1" = "--no-restart" ]; then
  echo "[mizou1984] Background update complete (GUI restart deferred)."
  exit 0
fi

echo "[mizou1984] Restarting Enigma2 GUI to load v${INSTALLED_VER:-6.4.0}..."
sync
sleep 1

if [ -f /var/lib/dpkg/status ]; then
  (sleep 2; systemctl restart enigma2) >/dev/null 2>&1 &
else
  (wget -qO- "http://127.0.0.1/web/powerstate?newstate=3" >/dev/null 2>&1 || true)
  (sleep 3; killall -9 enigma2) >/dev/null 2>&1 &
fi

exit 0
