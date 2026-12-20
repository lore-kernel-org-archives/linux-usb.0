Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728081;
	b=vD/PWpEw2U4WyL90W2Sww3K3c5P+zIA6ST69TBe+PSrZ5XACM0YPdjX9YwNvCC5O5u4A
	 8DkIRHBU5am65VvJRm2UU/acWsA+buUD3+tqI7LfnHFvX9PZCttaq9tDu80SS5ipWjVLK
	 wG4s5zFa6U0YfcEM1rUu4s5WaRHdE4dHSHMSLgjTRFKdrXQtWM8otKbdMyW54ZDIkUqHU
	 QSIok51S39JRtutTuVcLBVT0miOLlzCHNBgZ/2th36GPk2SNK8/oclgX7Pl9B1DbXt1O5
	 NCad2HX+AG4NZFVfK5CEg5uhBh9AY1LH/tVfodKoZyl3AfFMKVki4BvmW9Un60X6/Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728081;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=787F42E7wLkMn7dLB3CM93vsJb/LwkN//y+f1ILJ3fg=;
	b=npKoKM/bX7eR0IgBCwpO1lacHqyG4k5ALpsGh6ECEdlRy5E4IFGs23f9NcIDM3RMnhkE
	 mdZtFUrb6EazIbv/uMgvW731aBd4/y+whKu5jAKA47fKnrytjQj8kI659CdD35G+dgy6F
	 APdkhEgf+N+hsM4+ofGZCvF10vwvWVv6PKxdq/OILEASQ9XcwWF8HGNnZOxHUUMnhLUk0
	 SDly7tdMTuvsJMCpZ8ytOFcp+xMbcEfmgVLPO5KuZjpZwtqJn7+WsZ6rMEa0jaeCQis16
	 bA4M9g1YyHFdhQodvQHOhAnttiOPAcMRcJg4fqmBn/vo5+6i4uMh/osdWdFYUgl2lEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vvim0LlS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060EF60A261A;
	Sun, 20 Dec 2026 00:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vvim0LlS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F17C1F000DD;
	Sun, 20 Dec 2026 00:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728080;
	bh=787F42E7wLkMn7dLB3CM93vsJb/LwkN//y+f1ILJ3fg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Vvim0LlSE8tppAfXERX/8vqxWJyl6rALrAKmrjE2iStAVvX3RG1HJ0QUnuR2Bm4Rj
	 yokCQRIxqV5VCj98hllcKp7QE45biJygbwRoXm1tb1TW3Zn4/Yu4ncAdGNKb3RBcid
	 wWNL0qc8g6DKWaZGcnTTDlx1pDOjb/NmOVtxs8++1GsUGIfpEFxAM1xQCTp9D+VB2K
	 PymJUQB5sUqJ08ZInNJI+iS34TVb5Oo2J6JyqyElY6QoM6Cjew+qCq5jmjPFHrST9d
	 Rp7mtGnIiK4hM9FiGti0Qa+HMsgIHKxlwOY+iuO28MEYnXTODB5DXy279XFw6j06AY
	 G9KFso0TLZ7rw==
Subject: Re: [PATCH net-next v12 11/12] r8152: add TGPHY register access for
 RTL8157 and RTL8159
From: netdev-bot+sashiko@kernel.org
To: hsu.chih.kai@realtek.com
Cc: davem@davemloft.net, kuba@kernel.org, netdev@vger.kernel.org,
 nic_swsd@realtek.com, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
 edumazet@google.com, bjorn@mork.no, pabeni@redhat.com, andrew+netdev@lunn.ch,
 mail@birger-koblitz.de
Date: Sun, 20 Dec 2026 00:54:39 +0000
Message-ID: <179772807981.3147.3665300038342084800@kernel.org>
In-Reply-To: <20261218053749.45769-12-nic_swsd@realtek.com>
References: <20261218053749.45769-12-nic_swsd@realtek.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In wait_tgphy_cmd_ready() (drivers/net/usb/r8152.c), one busy-
  bit timeout on an ordinary PHY register access calls…
- [Low] The commit message says that marking the device inaccessible on a
  TGPHY busy timeout is done "as for the other hardware timeouts", and…
- [Low] The commit message describes a functional bug on RTL8157/RTL8159:
  the driver's OCP GPHY base switching…

--

r8152: add TGPHY register access for RTL8157 and RTL8159

This commit routes ocp_reg_read()/ocp_reg_write() through new per-chip
rtl_ops.phy_read/phy_write hooks. RTL8157 and RTL8159 now use the TGPHY
command channel instead of the OCP GPHY base switching, which can race
with the firmware's own PHY accesses. A TGPHY busy-bit timeout marks the
device inaccessible until it is reset or replugged.

> The legacy OCP GPHY
> access goes through OCP base switching shared with the firmware's own
> PHY accesses, and the two can race when the driver and the firmware
> access the PHY at the same time.  Use the TGPHY channel for these
> chips instead; older chips keep the OCP path.

[Severity: Low]
This describes a race in r8152_phy_read()/r8152_phy_write() on chips that
already have support in the driver. Because tp->ocp_base is cached,
PLA_OCP_GPHY_BASE is not rewritten, so the driver can access the wrong PHY
page.

Should this carry Fixes: tags for the commits that added these chips?

Fixes: fd3c7d080df5 ("r8152: Add support for the RTL8157 hardware")
Fixes: ad2a55b63b41 ("r8152: Add support for the RTL8159 chip")

Other fixes in this series use these tags, for example "r8152: add
rtl8157_unload() for RTL8157 and RTL8159" and "r8152: add
rtl8157_change_mtu() for RTL8157 and RTL8159". Without the tags, stable
tooling will not pick up this race fix for kernels that already support
these chips.

> If the busy bit does not clear in time, the device is marked
> inaccessible, as for the other hardware timeouts, so the remaining
> accesses of a register stream end early instead of each waiting for the
> timeout.

[ ... ]

> Marking the device inaccessible only latches the failure, as
> r8159_wait_backup_restore() does: no reset is queued, and the device
> stays unusable until it is reset or replugged.

[Severity: Low]
Are these comparisons accurate?

The sibling command channel helper wait_cmd_ready() uses the same busy bit
layout and the same 2000/20000 us poll. It only returns the error to
ocp_adv_read()/ocp_adv_write():

static int wait_cmd_ready(struct r8152 *tp, u16 cmd)
{
	return poll_timeout_us(u16 ocp_data = ocp_read_word(tp, MCU_TYPE_USB, cmd),
				!(ocp_data & ADV_CMD_BUSY), 2000, 20000, false);
}

On timeout, wait_autoload_done() only calls dev_err(), and
r8153_phy_status() gives up without latching anything.

r8159_wait_backup_restore() does not latch either. Its caller r8157_init()
calls rtl_set_inaccessible() once during init:

	if (r8159_wait_backup_restore(tp)) {
		rtl_set_inaccessible(tp);

So latching on a single PHY register access timeout looks like a new
policy, not existing practice. Could the commit message say so?

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index c00168f7145af..20402ab8d4caf 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c

[ ... ]

> @@ -1672,6 +1681,60 @@ static void ocp_reg_write(struct r8152 *tp, u16 addr, u16 data)
>  	ocp_write_word(tp, MCU_TYPE_PLA, ocp_index, data);
>  }
>  
> +static int wait_tgphy_cmd_ready(struct r8152 *tp)
> +{
> +	u16 ocp_data;
> +	int ret;
> +
> +	ret = read_poll_timeout(ocp_read_word, ocp_data,
> +				test_bit(RTL8152_INACCESSIBLE, &tp->flags) ||
> +				!(ocp_data & TGPHY_CMD_BUSY),
> +				2000, 20000, false, tp,
> +				MCU_TYPE_USB, USB_TGPHY_CMD);
> +	if (ret) {
> +		rtl_set_inaccessible(tp);
> +		dev_err(&tp->intf->dev, "TGPHY cmd busy timed out\n");
> +		return ret;
> +	}

[Severity: Medium]
Can a single 20 ms TGPHY timeout leave an RTL8157/RTL8159 unusable until
it is replugged?

This branch only sets RTL8152_INACCESSIBLE. The existing register access
failure path in r8152_control_msg() sets PROBE_SHOULD_RETRY during probe.
After probe, it queues a bounded reset:

	if (!test_bit(PROBED_WITH_NO_ERRORS, &tp->flags)) {
		set_bit(PROBE_SHOULD_RETRY, &tp->flags);
		return ret;
	}
	...
	if (tp->reg_access_reset_count < REGISTER_ACCESS_MAX_RESETS) {
		usb_queue_reset_device(tp->intf);
		tp->reg_access_reset_count++;

The flag is only cleared by rtl_set_accessible() in rtl8152_post_reset().
Nothing on this path schedules a reset that would get there.

During probe, a timeout can happen on this path:

rtl8152_probe_once()
  tp->rtl_ops.init() -> r8157_init()
    r8153_phy_status()
      ocp_reg_read()
        r8157_phy_read()
          wait_tgphy_cmd_ready()

rtl8152_probe_once() only checks PROBE_SHOULD_RETRY before it sets
PROBED_WITH_NO_ERRORS and returns 0. Would that register a netdev that
cannot be used?

The 20 ms budget is also much shorter than the time the driver allows the
PHY to stay unready elsewhere. r8153_phy_status() polls up to 500 x 20 ms,
rtl8152_set_speed() polls for BMCR_RESET to clear, and
rtl_phy_patch_request() waits on patch mode.

If one TGPHY command in those sequences is slow, the loop in
r8153_phy_status() stops early:

	for (i = 0; i < 500; i++) {
		data = ocp_reg_read(tp, OCP_PHY_STATUS);
		...
		msleep(20);
		if (test_bit(RTL8152_INACCESSIBLE, &tp->flags))
			break;

and the device stays marked inaccessible.

The commit message says recovery is left to a separate series. The last
patch in this series, "r8152: enable UPS for RTL8157 and RTL8159 QFN68",
adds another latch-without-recovery path in r8157_ups_en(). No recovery is
added there either, so this is still open at the end of the series.

> +
> +	return test_bit(RTL8152_INACCESSIBLE, &tp->flags) ? -ENODEV : 0;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218053749.45769-1-nic_swsd%40realtek.com
