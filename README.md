# word-aux-filter-lua-For-Rime

独立的 Rime 词辅过滤器，使用候选注释里的辅助码匹配词语。例如注释为 `nǐ;fr hǎo;nz` 时，脚本会从中读取 `fr` 和 `nz`。

## 安装

1. 使用带 librime-lua 的 Rime 前端，将 [aux_word_filter.lua](aux_word_filter.lua) 放到用户目录的 `lua/` 下。
2. 在当前方案的 `<方案 ID>.custom.yaml` 中，将以下设置合并到已有的 `patch`。用 `engine/filters/+` 追加过滤器，不要替换原有过滤器，也不要注册到 `translators`。

   ```yaml
   patch:
     "engine/filters/+":
       - lua_filter@*aux_word_filter
     "word_filter/enable_word_filter": true
     "word_filter/word_filter_match_indicator": "〔Matched!〕"
   ```

3. 重新部署并切换到该方案。过滤器需要能读到原始辅助码注释；如果方案中有清除这些注释的过滤器，把词辅过滤器放在它之前。

`enable_word_filter` 默认开启，设为 `false` 时保留原候选，不作词辅处理。匹配提示符可设为空字符串。

灵感来自 [Moran Project 的词辅实现](https://github.com/rimeinn/rime-moran/blob/main/lua/moran_express_translator.lua)。
