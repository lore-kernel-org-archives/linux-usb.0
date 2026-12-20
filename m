Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728079;
	b=D3Tv3yN8BKbjeYQWIcFCdQYvjR8QHFDMAHA08UnZll23j5ol+isND86t8SNjYLKA6H5d
	 RHmkRqfxBjuycSoiKlrDozxjXg4Nn8yRVbl9fgOPYPHZF60xaxTQpps9oygbzkUOGYHQw
	 DD7MHOFUVcIqqtjSpOxYtz5+Taxknzq0X7wfjEMH29dMD0Bqi9TvXklGaxy7ja4kuO75F
	 byqMcJsxyJSbAHVGW3siO/dqTqRme7MjOyRzQQ9vzC8Bt1bh9Y4Pv7shh1ulAeYbjvZUl
	 lUFTmdr0XRClBDJneSBP5sOlt9To3t+wBl/IfQCV0qJv/YP0I0qsbDdVe3b/jYPTBMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728079;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jfsmqJdPIiORDKix9fpnX0dqgNqDE1Gq9csqm86BHK4=;
	b=WIVWFh/zX3E/3iN6iuHCOuZom+sg4KVgGXWDFSMFnbsBswVOq5b0ve5ch/OP1X4j3ULX
	 +Y006t2IymjaVoTkMYyx/IhrHIpbklsDvV7s/CtLxjiifW8GRs7v/RKaDNTRAtcaMHiyS
	 0/xmT94HRKrjvB4MQh58nYAX3/NNdZIlolU3mQ/kYy5uj+etJ4C73WS8TLOnGBh6GwNk+
	 zfXofeIpo0bjJU24kxLEiKRjhLEYCMEiEpCGXTG4+ThiTF79HW8N3d8KGCAla1UOzLRvz
	 gNAlQGJtv/UkaEKXSsfNH7iQX3hln501+FIX9k01dRUFb38KIpAXystsoardZ7nTiYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnZfBCa3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E350D606A33E;
	Sun, 20 Dec 2026 00:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnZfBCa3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D28481F000DD;
	Sun, 20 Dec 2026 00:54:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728078;
	bh=jfsmqJdPIiORDKix9fpnX0dqgNqDE1Gq9csqm86BHK4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mnZfBCa3ZmWoM0vKIN/IJyy31/vBP/QAWAhMHyM/Js8IIF7QMqpMNcBluWguN0ZqD
	 PgobpDVZoawW3J2KjmMTSs+vN7m0TVOpSY/+7QnBNaw6uN+gQZ69tjsE5rg/b93rhk
	 ZwnqYgJ1ijjggFE5Y/7bF3VIVSXHOXThuxl2wk7/mVBKpajSTTL1bLThWmiG2nVvKs
	 qn++n8nr7zDfqICedAZ20mpoSVfIPPjVdeOAJBhzDD59BVdKoZWqFnzFTQHtVVZuEE
	 wf5soQNmT3kQ7qaRfdb0kJnznesZsCbi92S+NzYPCLq/EsEwp+jge0lI8zhwOz/aWA
	 xdyoGaU98bdhw==
Subject: Re: [PATCH net-next v12 06/12] r8152: add new init writes for
 RTL8156/8156B/8157/8159
From: netdev-bot+sashiko@kernel.org
To: hsu.chih.kai@realtek.com
Cc: davem@davemloft.net, kuba@kernel.org, netdev@vger.kernel.org,
 nic_swsd@realtek.com, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
 edumazet@google.com, bjorn@mork.no, pabeni@redhat.com, andrew+netdev@lunn.ch,
 mail@birger-koblitz.de
Date: Sun, 20 Dec 2026 00:54:37 +0000
Message-ID: <179772807740.3147.10695935230009881479@kernel.org>
In-Reply-To: <20261218053749.45769-7-nic_swsd@realtek.com>
References: <20261218053749.45769-7-nic_swsd@realtek.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message for "r8152: add new init writes for
  RTL8156/8156B/8157/8159" gives no reason for most of the new register…

--

r8152: add new init writes for RTL8156/8156B/8157/8159

This patch adds register writes from the vendor init sequence to
r8156_init() and r8157_init(). It clears PREBOOT_OPTION and RMT_WAKE_EN,
adds r8156b_u2phy_backup() for VER_13/15, and clears AUTO_SPEEDUP. On
RTL8157/8159 it also disables interrupt mitigation, clears the Warm RST /
Bus RST flag, adds RTL8159-only u1u2/u3phy patch writes, and clears
RX_END_TRANSFER_EN on all RTL8157/8159 versions.

> r8152: add new init writes for RTL8156/8156B/8157/8159
>
> Bring the per-generation init functions in line with the vendor init
> sequence by adding writes the shared r8156_init() never performed.
>
> - Clear PREBOOT_OPTION and RMT_WAKE_EN in r8156_init() and
>   r8157_init() to drop stale values.  RMT_WAKE_EN is the device's USB
>   remote wakeup enable.  The firmware sets it on the host's
>   SET_FEATURE(FUNCTION_SUSPEND) or SET_FEATURE(DEVICE_REMOTE_WAKEUP)
>   and clears it itself, so the driver never sets it.
>
> - Add r8156b_u2phy_backup() for RTL8156B (VER_13/15).
>
> - Clear AUTO_SPEEDUP in r8157_init().
>
> - Disable interrupt mitigation (0xcf04) in r8157_init().
>
> - Clear the Warm RST / Bus RST event flag (0xcd06 BIT(11)) in
>   r8157_init().
>
> - Clear the FW u1u2 patch option (0xb9a6 BIT(0)) and enable the u3phy
>   patch backup (0xb9a2) for RTL8159 (VER_17) only.

[Severity: Low]
This isn't a bug, but could the commit message say what each of these
writes fixes, or what goes wrong without it?

For most of them the only reason given is "in line with the vendor init
sequence". That reason applies to:

  - the PREBOOT_OPTION clear (PLA_INDICATE_FALG BIT(1)), where "to drop
    stale values" doesn't say what the bit does or what a stale value
    causes
  - the AUTO_SPEEDUP clear in USB_FW_CTRL
  - the Warm RST / Bus RST event flag clear (0xcd06 BIT(11))
  - the 0xb9a6 BIT(0) clear and the 0xb9a2 = 0x0448 write for RTL_VER_17
  - r8156b_u2phy_backup() for RTL_VER_13/15

The interrupt mitigation clear in r8157_init() has the same question.
rtl8157_unload() already does the same write:

drivers/net/usb/r8152.c:rtl8157_unload() {
    ...
	r8157_power_cut_en(tp, false);
	ocp_byte_clr_bits(tp, MCU_TYPE_USB, 0xcf04,
			  BIT(0) | BIT(1) | BIT(2) | BIT(7));
}

Why is it also needed at init time?

The other functional patches in this series carry Fixes: tags. They
include "r8152: fix RTL8156/RTL8156B/RTL8157/RTL8159 up and down
settings", "r8152: add rtl8157_unload() for RTL8157 and RTL8159",
"r8152: add rtl8157_change_mtu() for RTL8157 and RTL8159" and "r8152:
fix flow control for RTL8156/RTL8156B/RTL8157/RTL8159". Those patches add
the same kind of missing vendor writes to the same chips.

This one has no Fixes: tag and says nothing about user-visible impact,
so it's hard to tell whether it belongs with the fixes or in net-next.
Can the commit message state which applies?

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index aa07659a30544..b2c41dd04629e 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c

[ ... ]

> @@ -8647,6 +8675,10 @@ static void r8157_init(struct r8152 *tp)
>  
>  	r8157_u2p3en(tp, false);
>  
> +	/* Disable Interrupt Mitigation */
> +	ocp_byte_clr_bits(tp, MCU_TYPE_USB, 0xcf04,
> +			  BIT(0) | BIT(1) | BIT(2) | BIT(7));
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218053749.45769-1-nic_swsd%40realtek.com
