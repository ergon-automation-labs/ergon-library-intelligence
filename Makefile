.PHONY: help install compile test lint format format-check dialyze check clean release publish-release deploy-bot push bump-version

MIX ?= mix

help:
	@echo "Bot Army Intelligence (library) development tasks"
	@echo ""
	@echo "  install       Install dependencies"
	@echo "  compile       Compile the project"
	@echo "  test          Run the test suite"
	@echo "  lint          Credo"
	@echo "  format        Format code"
	@echo "  format-check  Verify formatting"
	@echo "  check         compile + lint + format-check + test"
	@echo "  push          Commit gate + push (libraries have no release)"

install:
	$(MIX) deps.get

# common.mk owns `compile` (hash detection + logging) and calls this.
_compile-impl:
	$(MIX) compile

test:
	$(MIX) test

lint:
	$(MIX) credo --strict

format:
	$(MIX) format

format-check:
	$(MIX) format --check-formatted

dialyze:
	$(MIX) dialyzer

check: compile lint format-check test

clean:
	$(MIX) clean
	rm -rf _build

# Shared targets (push, credo, pre-push-cleanup, bump-version, git-push).
# Defined once in bot_army_infra so they cannot drift per repo.
BOT_ARMY_COMMON_MK := $(abspath $(CURDIR)/../bot_army_infra/make/common.mk)
ifeq ($(wildcard $(BOT_ARMY_COMMON_MK)),)
$(warning bot_army_infra not found at $(BOT_ARMY_COMMON_MK) - shared targets unavailable)
else
include $(BOT_ARMY_COMMON_MK)
endif

# Libraries are compiled into bots; they have no release and no salt state.
release:
	@echo "⚠️  Libraries do not have standalone OTP releases. Use 'make push'."

publish-release:
	@echo "⚠️  Libraries do not have GitHub releases. They are versioned dependencies."

deploy-bot:
	@echo "⚠️  Libraries are not deployed. Redeploy the bots that depend on them."
