Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728074;
	b=DyocTvkYxrtIGBnbvxp2O7Ks/+cem19FVET1pM6712Ga/TfSfLcmlXZM0V5xjJ3UZQxp
	 urtRxDNI+3QtungGf83LOKySCdQWfG3jDbE0rHhcjTeZtr8in8xleXX2rgPMa1N1oSOMK
	 zRVl95o+PpPFV5g/CMbPFn3U1kFTY5ySETLYKvslURmpu0OUEoUs7ExMZFkImWk+B/yFv
	 T2Pyz6EHtKnDveSox/LWIf1bSgRzQHq0h6QD/D1f+AAia6SJpR/yJ5L3A+a5/hKR976oH
	 4yS8ihg7YIb8PxWAfaBT89LboKrcpGsOMU1UWRegd2x1lDoVmIUtVE5f7uyodkEKniA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728074;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=L8ndvepEOezulk26fTp37Fupvj2FkwUvZNmm5lhnx3Y=;
	b=xFEOLFsLR9JOkI7tQVGTca3Wf136zXPj+rs7PuCMyGyO79VwtIzqXX0E7g/bv3IcUfsM
	 cGmNC8VaXZb2KbNWOES0kgLGdoBV4+XnqXDSoWDqvYHjNYm83rK9ycP6Sp80WCiN2nOa8
	 KOlVwx3F0e1qDvqO6S0HNqo65Yr0YkzeH+vu2nfY1YaAtX2OeIyG9FhTOMCCaz/vpH43l
	 xioCHnWmT8KaoXMrqGOWhgNG/+A1rdlga878SaUBIlw9IO3rPHQdVxryV8J+r4RWhWnNz
	 +ODIkQi1xqqhxL6rR+IZYYFviFsKqCLo4Rj1g+IvadTycCAYZdtjhm0uhqAA9ixnxpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxSQlsTX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D16EF606A33F;
	Sun, 20 Dec 2026 00:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxSQlsTX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 075A31F000D9;
	Sun, 20 Dec 2026 00:54:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728074;
	bh=L8ndvepEOezulk26fTp37Fupvj2FkwUvZNmm5lhnx3Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lxSQlsTXZH2Do5JaGQQoPxs3P3kSbEhGPetLHzivYTYWzzDtyOIsMUi2ZrVDM/hS+
	 /toQ2Mbj5Sq0r/kIcjG0vQtWs7/ezCfF1fX08a4Ykzze1OSp7HcbwlKAf7MmA35jjk
	 2Qutsb16D9iRkxOjhRDnNWxd2EOWF4ueTXy/ePL98E9kAk3iOy43M17lwU+9Lo2e83
	 wxqGdjBRIqp5h2e+Uer/rLA9utruaqQwL/EayOlbVZFFz3rNHeNkvG1Gtjsb2ZAfzc
	 26oy4dJHrd/BhV3G+MZY/hAsWszvxAhFnNhrOLHQeKMk9VkbwTC3FfmAwF/m5YFOEn
	 fI/RAQeNgkg6w==
Subject: Re: [PATCH net-next v12 03/12] r8152: add rtl8157_change_mtu() for
 RTL8157 and RTL8159
From: netdev-bot+sashiko@kernel.org
To: hsu.chih.kai@realtek.com
Cc: davem@davemloft.net, kuba@kernel.org, netdev@vger.kernel.org,
 nic_swsd@realtek.com, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
 edumazet@google.com, bjorn@mork.no, pabeni@redhat.com, andrew+netdev@lunn.ch,
 mail@birger-koblitz.de
Date: Sun, 20 Dec 2026 00:54:33 +0000
Message-ID: <179772807354.3147.11114002168345024205@kernel.org>
In-Reply-To: <20261218053749.45769-4-nic_swsd@realtek.com>
References: <20261218053749.45769-4-nic_swsd@realtek.com>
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

- [Low] This patch carries two Fixes: tags (fd3c7d080df5, ad2a55b63b41),
  so it is likely to go to stable, but the commit message never says…

--

r8152: add rtl8157_change_mtu() for RTL8157 and RTL8159

This patch adds rtl8157_change_mtu() for RTL8157 and RTL8159. The new
helper sets PLA_MTPS from the configured MTU: max_pkt_size / 64, at
least 10K and capped at 0xff. The old code used the fixed MTPS_JUMBO
from rtl8156_change_mtu(). rtl8156_up() now calls
tp->rtl_ops.change_mtu(), so each chip uses its own helper.

> RTL8157 and RTL8159 used rtl8156_change_mtu(), which programs a fixed
> MTPS_JUMBO. Per the datasheet they need an MTPS scaled from the
> configured MTU instead: max_pkt_size / 64, at least 10K and capped
> at 0xff.

[ ... ]

> Fixes: fd3c7d080df5 ("r8152: Add support for the RTL8157 hardware")
> Fixes: ad2a55b63b41 ("r8152: Add support for the RTL8159 chip")

[Severity: Low]
Could the commit message say what goes wrong with the fixed MTPS_JUMBO
on these chips?

With two Fixes: tags this patch will likely go to stable. The message
only says the chips "need" a scaled MTPS "per the datasheet". It does
not give the user-visible symptom, such as dropped or truncated jumbo
TX frames, a TX hang, or something else. It also does not say which
MTU range is affected.

The change also reaches users who never set a jumbo MTU. The old value
was 0xc0:

drivers/net/usb/r8152.c:
    #define MTPS_JUMBO		(12 * 1024 / 64)

rtl8156_change_mtu() wrote that value for every MTU:

    ocp_write_byte(tp, MCU_TYPE_PLA, PLA_MTPS, MTPS_JUMBO);

The new rtl8157_change_mtu() does this:

    /* Use at least 10K for MTPS */
    ocp_data = max_t(u32, max_pkt_size, 10 * 1024) / 64;

When mtu_to_size(mtu) <= 10240, PLA_MTPS is now 0xa0. That includes
the default MTU of 1500 (max_pkt_size = 1522). So the default-MTU
value drops from 12K to 10K.

At the top of the range, max_mtu for RTL_VER_16/17 is
size_to_mtu(16 * 1024). That gives 0x100, which is capped to 0xff.

Could the commit message mention the symptom being fixed? Could it also
note that the MTPS for the default MTU drops from 12K to 10K, so stable
maintainers can judge the risk?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218053749.45769-1-nic_swsd%40realtek.com
