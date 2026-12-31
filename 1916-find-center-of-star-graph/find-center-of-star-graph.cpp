class Solution {
public:
    int findCenter(vector<vector<int>>& edges) {
        vector<int>deg(100001,0);

        for(auto &e:edges) deg[e[1]]++;

        int ans=INT_MIN, index=-1;
        for(int i=0;i<deg.size();i++){
            if(deg[i]>ans){
                ans=deg[i];
                index=i;
            }
        }
        return index;
    }
};