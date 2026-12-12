Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065611;
	b=sGrqtpTvhv+iNH9aovkvG0v9t8lTy2HyG/twbKtNxj0s8xeaLyJeEPI9Xsu96rEzn1v9
	 el5Xc7Jy9/RVFDFVUwlHvBN/WG293w02VOHHq6WZdRIrh97V7cJa0ZeveFBhTppc+h1hY
	 UzX91oYBogg9nffFRLwNgPcHUWj7/8U+Gvn5/n21grIo3dLm3vRIrS6+/hsHGHtdXnEZr
	 N6FcC+0b6MemRYL5lHXaIm9gvGubu8a0MBI1w2gBwgFosgxplzU3gozHOgOSzkmAS3oLU
	 KVxwPXR3MLXiHZjJvZu9/Zo+re/lIUu8YveJ5UhbUZyUcfbauZeWhpLoYrHEnypeJcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065611;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cIK7SmMeOdAr79+l5OHg5+j8P0IQ40zdjgYDmf/FoH4=;
	b=GrBwbo+1oXNj4XUGEZkNE4I+PnRbm5YgIl2eVyuNbT4bIHbBVPGFuYVqkcnqIPx07Jv8
	 8CxffnRPIg0q09LRf2GQ/EfLxbYBvr5ufH8SXw4ZpWOJUh6UIfSozKAtVnyllcKz0oo73
	 2YhvcwCTJSvTUgBEE82Tl4Q3xG8cOy4gQp7YyX2wPfdWbRNnRW9CSxE/9KEUUz+7ut32O
	 OatfxzqY8n6bV4XrEx0K656+N0KwK+DDbwI4eHOteCDvnDdkt7kb+Q1XOr+CES9aEkbmI
	 sN8UniYX43NUznOvc5iQ3tMb9xQ2sYsu+SwH11HHyHY/HX2pT4oZ4ZnXMZk9SIRs+wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxLASqau;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3568660A2635;
	Sat, 12 Dec 2026 08:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxLASqau
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BB2A1F0156E;
	Sat, 12 Dec 2026 08:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797065610;
	bh=cIK7SmMeOdAr79+l5OHg5+j8P0IQ40zdjgYDmf/FoH4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AxLASqaurzz1hu+HHii3iP4UC/mX/vUjCbuqbMZKWktzSPK2KkQ1qd1iFLMz146Hi
	 V/E0H6UQxElwd622uVfNVGwKHvNyX0RFKySvoGEy3pa9QiQQzEofYjjstP1BLn9MRN
	 anPv8adPOKcIPQD6S4xwdv2QEDMQv8SWQPHXMewTV93O6Q2aEN+Ds7x8M1p1U+NUfV
	 FvA7B9kPUNdrFjOBjT+NRdITcAT0ZYyH/FopSvqDMHFJwigAVowsh8N2OtILVblvBa
	 MhCV1ZRhUASWWrXSKMxqmiD0AeBIsyh9aGsxIPGmFC9dnG0fV9IMRfLEefjMbG/mrZ
	 QzI5YOrEnnpBg==
Subject: Re: [PATCH net-next v11 11/12] r8152: add TGPHY register access for
 RTL8157 and RTL8159
From: netdev-bot+sashiko@kernel.org
To: hsu.chih.kai@realtek.com
Cc: davem@davemloft.net, kuba@kernel.org, netdev@vger.kernel.org,
 nic_swsd@realtek.com, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
 edumazet@google.com, bjorn@mork.no, pabeni@redhat.com, andrew+netdev@lunn.ch,
 mail@birger-koblitz.de
Date: Sat, 12 Dec 2026 08:53:29 +0000
Message-ID: <179706560953.3148.11718265833877405467@kernel.org>
In-Reply-To: <20261208072343.2411-12-nic_swsd@realtek.com>
References: <20261208072343.2411-12-nic_swsd@realtek.com>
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

Critical: 0 · High: 0 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] On RTL8157/RTL8159 (RTL_VER_16, RTL_VER_17_*), this patch
  sends PHY accesses through rtl_tgphy_access().
- [Medium] set_carrier() now returns early when the MII_BMSR read fails
  (`bmsr = r8152_mdio_read(tp, MII_BMSR); if (bmsr < 0) return;`).
- [Medium] rtl_phy_patch_request() now gives up on the first failed TGPHY
  read of OCP_PHY_PATCH_STAT inside its PATCH_READY poll (`ret =…

--

r8152: add TGPHY register access for RTL8157 and RTL8159

This adds a TGPHY command channel for PHY register access on RTL8157 and
RTL8159. Accesses go through new rtl_ops.phy_read/phy_write hooks. A TGPHY
access can time out, so the PHY accessors now return int, and several
callers were updated to act on failures.

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index 392b7015f4925..510f1947450a2 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c

[ ... ]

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
> +
> +	if (ret)
> +		dev_err_ratelimited(&tp->intf->dev, "TGPHY cmd busy timeout\n");
> +
> +	return test_bit(RTL8152_INACCESSIBLE, &tp->flags) ? -ENODEV : ret;
> +}
> +
> +static int rtl_tgphy_access(struct r8152 *tp, u16 addr, u16 *data, bool write)
> +{
> +	u16 cmd = 0;
> +	int ret;
> +
> +	ret = wait_tgphy_cmd_ready(tp);
> +	if (ret < 0)
> +		goto out;
> +
> +	if (write) {
> +		cmd |= TGPHY_CMD_WR;
> +		ocp_write_word(tp, MCU_TYPE_USB, USB_TGPHY_DATA, *data);
> +	}
> +
> +	ocp_write_word(tp, MCU_TYPE_USB, USB_TGPHY_ADDR, addr);
>  
> -	return data & clear;
> +	cmd |= TGPHY_CMD_BUSY;
> +	ocp_write_word(tp, MCU_TYPE_USB, USB_TGPHY_CMD, cmd);

[Severity: Medium]
If the first wait_tgphy_cmd_ready() times out, the command is never
posted and RTL8152_INACCESSIBLE stays clear. What happens to the long PHY
write streams that still ignore the return value?

For example, rtl8152_fw_phy_union_apply() and rtl8152_fw_phy_nc_apply()
both do this:

	ocp_reg_write(tp, OCP_SRAM_ADDR, __le16_to_cpu(phy->fw_reg));
	for (i = 0; i < num; i++)
		ocp_reg_write(tp, OCP_SRAM_DATA, __le16_to_cpu(data[i]));

r8157_hw_phy_cfg() and r8159_hw_phy_cfg() also have hard-coded
OCP_SRAM2_DATA runs like this.

After a one-off timeout, the dropped word shifts the rest of the
auto-increment run one address low. The PHY MCU then runs a shifted patch
or uses shifted coefficients. The device stays accessible, and
rtl8152_apply_firmware() still records the firmware version as loaded.

The commit message leaves this shift to a follow-up. It doesn't cover a
second effect. If the busy bit stays set, which the commit message treats
as a persistent hardware error, every remaining access in the stream
waits the full 20 ms poll.

Could a firmware block of a few thousand words then hold tp->control for
tens of seconds from hw_phy_work, resume or reset_resume? That would block
the ethtool, ioctl and suspend paths that need the mutex.

The old OCP path had no busy wait. A failed control transfer marked the
device inaccessible, which ended the stream early.

Could these streams stop at the first error, or could the timeout be
latched so later accesses fail fast?

[ ... ]

> @@ -4597,36 +4767,52 @@ static inline void rtl_reset_ocp_base(struct r8152 *tp)
>  static int rtl_phy_patch_request(struct r8152 *tp, bool request, bool wait)
>  {

[ ... ]

> -	for (i = 0; wait && i < 5000; i++) {
> -		u32 ocp_data;
> +	if (ret < 0)
> +		return ret;
>  
> -		if (test_bit(RTL8152_INACCESSIBLE, &tp->flags))
> -			return -ENODEV;
> +	for (i = 0; wait && i < 5000; i++) {
> +		if (test_bit(RTL8152_INACCESSIBLE, &tp->flags)) {
> +			ret = -ENODEV;
> +			goto err;
> +		}
>  
>  		usleep_range(1000, 2000);
> -		ocp_data = ocp_reg_read(tp, OCP_PHY_PATCH_STAT);
> -		if ((ocp_data & PATCH_READY) ^ check)
> +		ret = ocp_reg_read(tp, OCP_PHY_PATCH_STAT, &ocp_data);
> +		if (ret < 0)
> +			goto err;
> +		else if ((ocp_data & PATCH_READY) ^ check)
>  			break;
>  	}

[Severity: Medium]
Should a single failed read of OCP_PHY_PATCH_STAT end the PATCH_READY
handshake here?

Elsewhere in this patch, r8153_phy_status() and the BMCR_RESET wait in
rtl8152_set_speed() keep polling after a failed read. This loop stops at
the first one, releases PATCH_REQUEST and returns the errno.

On RTL8157/RTL8159, one TGPHY busy timeout during this poll makes
r8157_hw_phy_cfg() and r8159_hw_phy_cfg() return early:

	if (rtl_phy_patch_request(tp, true, true))
		return;

By then, r8153_aldps_en(tp, false) and rtl_eee_enable(tp, false) have
already turned off ALDPS and EEE. Neither is turned back on, but
tp->eee_en still reports EEE as enabled. rtl_green_en(), the ups_info
updates and set_bit(PHY_RESET) are skipped as well.

This early return already existed for -ETIME, but before this patch the
PHY reads on these chips could not fail. The code doesn't show whether a
busy timeout can happen briefly while the PHY MCU enters patch mode, so
this depends on how the hardware behaves.

[ ... ]

> @@ -7240,8 +7482,13 @@ static void set_carrier(struct r8152 *tp)
>  {
>  	struct net_device *netdev = tp->netdev;
>  	struct napi_struct *napi = &tp->napi;
> +	int bmsr;
>  
> -	if (r8152_mdio_read(tp, MII_BMSR) & BMSR_LSTATUS) {
> +	bmsr = r8152_mdio_read(tp, MII_BMSR);
> +	if (bmsr < 0)
> +		return;
> +
> +	if (bmsr & BMSR_LSTATUS) {

[Severity: Medium]
Can this early return leave the TX queue stopped while the carrier is on?

The return also skips this branch further down in set_carrier():

	} else if (netif_queue_stopped(netdev) &&
		   skb_queue_len(&tp->tx_queue) < tp->tx_qlen) {
		netif_wake_queue(netdev);
	}

Consider this sequence on RTL8157/RTL8159:

intr_callback()
    link-down report while netif_carrier_ok() is true
    netif_stop_queue(tp->netdev);
    set_bit(RTL8152_LINK_CHG, &tp->flags);

rtl_work_func_t()
    test_and_clear_bit(RTL8152_LINK_CHG, &tp->flags)
    set_carrier()
        r8152_mdio_read(tp, MII_BMSR) returns -ETIMEDOUT
        return;

Suppose the link comes back up before another link-down interrupt. Later
intr_callback() calls then see the link up with the carrier on. They don't
set RTL8152_LINK_CHG again, so set_carrier() doesn't run again.

The other wake paths don't seem to help:

- r8152_tx_agg_fill() is only reached from tx_bottom(), and only with a
  non-empty tx_queue.
- The stack doesn't call start_xmit on a stopped queue.
- _rtl8152_set_rx_mode() only runs when the rx mode changes.

Would TX then stall until rtl8152_tx_timeout() fires and calls
usb_queue_reset_device()?

The commit message says "a later one sets RTL8152_LINK_CHG again if the
carrier is still out of step". In this case the carrier and the link
agree, and only the queue state is out of date.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208072343.2411-1-nic_swsd%40realtek.com
