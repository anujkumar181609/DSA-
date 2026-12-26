class Solution {
public:
    vector<int> toggleLightBulbs(vector<int>& bulbs) {
        vector<int>dp(101,0);

        for(int i=0;i<bulbs.size();i++){
            if(dp[bulbs[i]]==0) dp[bulbs[i]]=1;
            else dp[bulbs[i]]=0;
        }

        vector<int>ans;
        for(int i=1;i<=100;i++) if(dp[i]==1) ans.push_back(i);
        return ans;
    }
};