import Config

# The library reads its bucket from its own key first, then from the bridge's
# key, which is where the deployment currently sets it. Both resolve today;
# this file exists so the library's own key has an obvious home.
config :bot_army_library_intelligence, bucket: "INTELLIGENCE_BLACKBOARD"
