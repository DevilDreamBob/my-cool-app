import random
import discord
from discord.ext import commands
from discord import app_commands

class BullshitGenerator(commands.Cog):
    def __init__(self, bot: commands.Bot):
        self.bot = bot
        
        # 📌 豐富的唬爛文語料庫
        self.famous_quotes = [
            "這不禁令我深思。",
            "這似乎解答了我的疑惑。",
            "帶著這句話，我們還要更加慎重的審視這個問題：",
            "我們不得不面對一個非常尷尬的事實，那就是，",
            "我們一般認為，抓住了問題的關鍵，其他一切則會迎刃而解。",
            "那麼，",
            "我們都知道，這是一門嚴肅的科學，不能馬虎。",
            "要想清楚，這到底是一種怎麼樣的存在。",
            "了解清楚這到底是一種怎麼樣的存在，是解決一切問題的關鍵。",
            "一般來講，我們都必須務必慎重的考慮考慮。",
            "而這些並不是完全重要，更加重要的問題是，",
            "對我個人而言，這不僅僅是一個重大事件，還可能會改變我的人生。",
            "人的一生，本就應該為了解決這個問題而奮鬥。",
            "不可否認，這背後的邏輯與發展規律，是值得所有人探討的。"
        ]
        
        self.nonsense_phrases = [
            "是在過去、現在、未來都不可或缺的一部分。",
            "的發生，到底需要如何做到，不的發生，又會如何產生。",
            "究竟該如何實現，這對我們來說意義重大。",
            "的背後，隱藏著一個不可告人的宇宙秘密。",
            "看似只是一個普通的概念，但實際上牽動著全球經濟的發展。",
            "在不經意間就會影響我們的一生，讓我們無處可逃。",
            "引發了無數科學家的爭論，至今仍沒有人能給出標準答案。",
            "這件事情，在網路上引發了廣大網友的熱烈討論與集體焦慮。",
            "絕對不是偶然，而是某種必然發展的歷史結果。",
            "如果能夠被妥善解決，對於人類文明無疑是一次巨大的飛躍。"
        ]

    def generate_bs(self, topic: str, length: int = 500) -> str:
        """核心唬爛文生成邏輯（修正隨機邏輯並支援長文）"""
        if not topic.strip():
            return "（你什麼都沒輸入，是要我唬爛空氣嗎？💢）"
            
        result = f"關於**【{topic}】**，"
        
        # 循環拼接直到達到指定字數
        while len(result) < length:
            choice = random.randint(1, 3)  # 🎲 修正：加入隨機選號機制
            if choice == 1:
                result += random.choice(self.famous_quotes)
            elif choice == 2:
                result += f"{topic}{random.choice(self.nonsense_phrases)}"
            else:
                result += "隨之而來的，便是一連串令人意想不到的連鎖反應，這使得每個人都陷入了深思。"
                
        # 截斷並確保字數不要溢出太多
        return result[:length] + "..."

    # === 2. 現代斜線指令 (/唬爛) ===
    @app_commands.command(name="唬爛文產生器", description="自動生成一篇關於特定主題的搞笑廢文與幹話！")
    @app_commands.describe(
        topic="你想唬爛的主題（例如：為什麼期末報告寫不出來）",
        length="預計生成的文字長度 (預設 500 字，上限 1800 字)"
    )
    async def bs_slash(self, interaction: discord.Interaction, topic: str, length: int = 500):
        # 限制字數上限
        length = min(max(50, length), 1800)
        
        # 先回應 Discord 伺服器，避免 3 秒內沒回應導致超時（長文必備）
        await interaction.response.defer()
        
        article = self.generate_bs(topic, length)
        
        embed = discord.Embed(
            title=f"📝 唬爛文產生器 —— 關於《{topic}》",
            description=article,
            color=discord.Color.green()
        )
        embed.set_footer(text=f"Requested by {interaction.user.name} • 字數設定: {length}")
        
        # 發送最終結果
        await interaction.followup.send(embed=embed)

# 載入 Cog 的必要函式
async def setup(bot: commands.Bot):
    await bot.add_cog(BullshitGenerator(bot))
