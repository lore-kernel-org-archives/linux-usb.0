Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798489372;
	b=Lnl78PzGcHUzRHsadktXUbXiWagK/Eh6aGklMD5+dSj/shFIjPq7S5F4NXaZK5/7WOnY
	 L2IkbVt6YjauvBxH3KIG2VItaPJjisSX8G7bllUzT93BVnvEKOphszAd3HeX1r8IIe9Rp
	 NbPq+szYH817mPQdEziw78mQw0MmHQYEkXDEvBPiRpumIRoAtoso1AMLMsLUz6wj3jky7
	 uxBFu6xgPQ95qViYXUrgnQsdUrCdvH/HDE4dLJILeczEmHDUOxkrwCOt+5e57UUGcbb3e
	 PQVUndqkV21VY6S/QrcTuq6/7F2a0mtvBMWKSRyzCyehXJTTd3Ky3bpI682uXJoQRbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798489372;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=U+UcwjaysAWe0uXHkX7KExFJK7U0US4oIm8Yc1sox5A=;
	b=U2Cvb5oGS+GZ3dMVNN3PJBuHyaBZk8FL0SGM24Wl4Ai4ERTqDsoJ5U2QVaUE1JthIM5S
	 tqseinuF9keTBmCABj3HLv1tMcUdQcF9ENRYH8Plo3Oc0eKNLoWHfBCcsKb1x3toF+1Wt
	 17VN6GgrCxAagOXTywQKCesOEOwL7IztMXHsk91U5bhMRvFrGPtx4gcfbUnOOoYwBlPpu
	 h7CQe6iJcwZJVfZ3OYyGf2ODPnJp4cEMJy9EHwLgfnoGp+SjtYE9aTtFd1GF3oQGQWbHC
	 QzE5PsvQEupRsOCR3GmcEZf2+/2m9gDqavDZ6yLrlJRilUmVzUIiZiO3T0i4eKODm5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHsRvzU+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDAB3606A31F;
	Mon, 28 Dec 2026 20:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHsRvzU+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00E461F000D9;
	Mon, 28 Dec 2026 20:22:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798489372;
	bh=U+UcwjaysAWe0uXHkX7KExFJK7U0US4oIm8Yc1sox5A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KHsRvzU+Fi46lAUVj8BQFgwfywVX6L7O9woeYrqZr6pf01Oaekxfzf1SyD3W/P53B
	 Y17Mz7NL1FRlLzwsxolx1WN2nsTcsuCM8Pa5vQC6MvbwVt8YnmabycHyYwHhRRcYZ/
	 8DsuULUkZMjwxegJ9b4vOl28LV+Y+KfgHC+vwk3HKMtEZICLYfhBphUiNze1JJOgZC
	 IwN8gM4PvA/t64iSl7u3cI9NXdr5TcNElXa/7JA+rsQULFwxMViwG1IxmeY1/TaRO/
	 uKoMbz+N4jkAArn1uOr/jm6ifz67qJALrIqa2KFfHC4IKmumKngVyFKvd4pPXQKeeL
	 aHTzy5dcq481Q==
Subject:
 Re: [PATCH net v3] r8152: Initialize the read buffer in generic_ocp_read()
From: netdev-bot+sashiko@kernel.org
To: weidongw@illinois.edu
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hayeswang@realtek.com,
 linux-usb@vger.kernel.org, netdev@vger.kernel.org
Date: Mon, 28 Dec 2026 20:22:51 +0000
Message-ID: <179848937153.179043.264511855790598509@kernel.org>
In-Reply-To: <20261224-kbug-l2877-v3-1-6d078ed478bc@illinois.edu>
References: <20261224-kbug-l2877-v3-1-6d078ed478bc@illinois.edu>
X-sashiko-severity: High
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

Critical: 0 · High: 2 · Medium: 1 (1) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] get_registers() (drivers/net/usb/r8152.c:1383) converts a short
  control-IN transfer to -EREMOTEIO only after r8152_control_msg() has…
- [High] The short-transfer leak that this patch fixes in get_registers()
  is still reachable in __rtl_get_hw_ver()…
- [Medium] generic_ocp_read() (drivers/net/usb/r8152.c:1427) now pre-
  fills the buffer with 0, while the driver's existing convention for a…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  rtl8152_post_reset() (drivers/net/usb/r8152.c:8576) clears…

--

r8152: Initialize the read buffer in generic_ocp_read()

This commit zeroes the caller's buffer at the start of generic_ocp_read(), so
early returns no longer leave it uninitialized. It also makes get_registers()
fail a short control transfer with -EREMOTEIO, so that the buffer gets the
existing 0xff fill.

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index d3bb7ee9c9bf3..631350c5bb85f 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c
> @@ -1380,10 +1380,13 @@ int get_registers(struct r8152 *tp, u16 value, u16 index, u16 size, void *data)
>  				RTL8152_REQ_GET_REGS, RTL8152_REQT_READ,
>  				value, index, tmp, size, "read");
>  
> +	if (ret >= 0 && ret != size)
> +		ret = -EREMOTEIO;
> +

[Severity: High]
Is this check too late to get the driver's normal handling for a failed
register access?

When the device returns fewer than size bytes, r8152_control_msg() in
drivers/net/usb/r8152.c has already treated the transfer as a success:

	if (ret >= 0) {
		tp->reg_access_reset_count = 0;
		return ret;
	}

So the short read never reaches rtl_set_inaccessible(), PROBE_SHOULD_RETRY or
usb_queue_reset_device(). get_registers() then discards any bytes that did
arrive and fills the buffer with 0xff, while the device stays accessible.

ocp_read_dword(), ocp_read_word() and ocp_read_byte() ignore the error, so
can the read-modify-write helpers now write the all-ones value back to the
hardware? For example, ocp_byte_w0w1() does:

	ocp_data = ocp_read_byte(tp, type, index);
	ocp_data = (ocp_data & ~clear) | set;
	ocp_write_byte(tp, type, index, ocp_data);

With a short read in this path:

rtl_enable()
  ocp_byte_set_bits(tp, MCU_TYPE_PLA, PLA_CR, CR_RE | CR_TE)
    ocp_byte_w0w1()

PLA_CR would be written as 0xff, which also sets CR_RST. The comment in
r8152_control_msg() says that writing back modified garbage like this can
fully wedge the adapter.

Probe looks affected as well. If the PLA_IDR or PLA_BACKUP read is short,
determine_ethernet_addr() takes this branch, which has no random address
fallback:

	if (ret < 0) {
		netif_err(tp, probe, dev, "Get ether addr fail\n");

rtl8152_probe_once() ignores the result of set_ethernet_addr(), and
PROBE_SHOULD_RETRY is not set by this failure. Can probe then succeed with no
MAC address assigned?

Could the short read be detected inside r8152_control_msg(), before the
ret >= 0 branch, so that it goes through the existing block, retry and reset
handling?

[Severity: High]
Does __rtl_get_hw_ver() in drivers/net/usb/r8152.c need the same length
check?

It issues its own RTL8152_REQ_GET_REGS read through usb_control_msg(), so
neither the check here nor the zeroing in generic_ocp_read() covers it. The
buffer is not zeroed, and any positive length is accepted:

	tmp = kmalloc_obj(*tmp);
	...
		if (ret > 0) {
			ocp_data = (__le32_to_cpu(*tmp) >> 16) & VERSION_MASK;
			break;
		}

The version is decoded from bytes 2 and 3. If the device returns 1 or 2
bytes, both are stale slab contents. If it returns 3 bytes, byte 3 is stale.

The masked value selects the chip version, and if it matches no known version
it is printed to the kernel log:

	dev_info(&udev->dev, "Unknown version 0x%04x\n", ocp_data);

The commit message describes accepted short transfers exposing heap contents,
and that still seems reachable here for the same vendor request. Would
requiring ret == sizeof(*tmp) before decoding close it?

>  	if (ret < 0)
>  		memset(data, 0xff, size);
>  	else
> -		memcpy(data, tmp, size);
> +		memcpy(data, tmp, ret);
>  
>  	kfree(tmp);
>  
> @@ -1421,6 +1424,9 @@ static int generic_ocp_read(struct r8152 *tp, u16 index, u16 size,
>  	u16 limit = 64;
>  	int ret = 0;
>  
> +	if (data)
> +		memset(data, 0, size);
> +

[Severity: Medium]
Should this fill be 0xff rather than 0, to match what get_registers() already
uses for a failed read (commit f53a7ad18959)?

Two failures return before the 0xff fill in get_registers() is applied:
RTL8152_INACCESSIBLE already being set, and kmalloc() of the bounce buffer
failing. Since the ocp_read_*() helpers discard the error, both now look like
a register that reads as 0.

For active-high busy bits, 0 means done. With RTL8152_INACCESSIBLE set,
wait_cmd_ready() returns success at once:

	return poll_timeout_us(u16 ocp_data = ocp_read_word(tp, MCU_TYPE_USB, cmd),
				!(ocp_data & ADV_CMD_BUSY), 2000, 20000, false);

ocp_adv_read() then returns 0 with *data set to 0, where an all-ones value
would have produced a timeout error.

If the bounce buffer allocation fails instead, can rtl8152_nic_reset() treat
CR_RST as cleared without having read the device?

		if (!(ocp_read_byte(tp, MCU_TYPE_PLA, PLA_CR) & CR_RST))
			break;

The device is still accessible in that case, so ocp_dword_w0w1(),
ocp_word_w0w1(), ocp_byte_w0w1() and _rtl8152_set_rx_mode() could also write
a value derived from 0 and clear unrelated configuration bits.

Pre-filling with 0xff would still close the information leak and keep a
single failure value. Making the read-modify-write paths safe would need the
read error to be checked.

>  	if (test_bit(RTL8152_INACCESSIBLE, &tp->flags))
>  		return -ENODEV;
>  

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
rtl8152_post_reset() in drivers/net/usb/r8152.c clear RTL8152_INACCESSIBLE in
the middle of another context's register read-modify-write?

rtl8152_post_reset() calls rtl_set_accessible() without holding tp->control,
while rtl_hw_phy_work_func_t() may be running register sequences under that
mutex. generic_ocp_read() and generic_ocp_write() each test the flag
separately, and ocp_word_w0w1() ignores the read error:

rtl_hw_phy_work_func_t()             rtl8152_post_reset()
  ocp_word_w0w1()
    ocp_read_word()
      flag set, read fails
                                       rtl_set_accessible(tp)
    ocp_write_word()
      flag clear, write goes out

The freshly reset device would then be written with a value that never came
from the hardware. With this patch that value is derived from a deterministic
0 instead of uninitialized stack data.

rtl8152_pre_reset() does not appear to rule this out. It cancels only
tp->schedule and not tp->hw_phy_work:

	cancel_delayed_work_sync(&tp->schedule);

It also takes tp->control only when the netdev is running with carrier up.

This needs the PHY work to still be running when the reset completes. Is
there anything else that serializes the two?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224-kbug-l2877-v3-1-6d078ed478bc%40illinois.edu
