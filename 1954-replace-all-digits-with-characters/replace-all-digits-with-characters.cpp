class Solution {
public:
    string replaceDigits(string s) {
        char c;
        for(int i=0;i<s.size();i++){
            if(isdigit(s[i]) && c!=' ') {
                int val=s[i]-'0';
                s[i]= c+val;
            }
            else c=s[i];
        }
        return s;
    }
};