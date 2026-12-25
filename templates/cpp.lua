local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

return {
    s("cpbase", {
        t({
            "#include <bits/stdc++.h>",
            "",
            "using namespace std;",
            "typedef long long ll;",
            "typedef vector<int> vi;",
            "typedef vector<ll>  vll;",
            "#define PB push_back",
            "#define rep(i,a,b) for (int i = a; i <= b; i++)",
            "const ll inf = 1e9+1;",
            "",
            "int main()",
            "{",
            "    ios::sync_with_stdio(0);",
            "    cin.tie(0);",
            "",
        }),
        i(1),
        t({
            "",
            "}",
        }),
    }),

    s("cf", {
        t({
            "#include <bits/stdc++.h>",
            "",
            "using namespace std;",
            "typedef long long   ll;",
            "typedef vector<int> vi;",
            "typedef vector<ll>  vll;",
            "#define PB push_back",
            "#define rep(i,a,b) for (int i = a; i <= b; i++)",
            "const ll inf = 1e9+1;",
            "",
            "void solve()",
            "{",
            "",
        }),
        i(1),
        t({
            "",
            "}",
            "",
            "int main()",
            "{",
            "    ios::sync_with_stdio(0);",
            "    cin.tie(0);",
            "",
            "    int t; cin >> t;",
            "",
            "    while (t--)",
            "        solve();",
            "}",
        }),
    }),

    s("fori", {
        t("for (int i = 0; i < "),
        i(1),
        t("; i++)"),
    }),
}
