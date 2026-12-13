Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135322;
	b=kaULGG3iXBkB+ooVigvxIUIeNukkLnl9/q5Nu+aF+smg3017FSuxIys+colSiPC0JFMK
	 63RSiX50DhVV8gSccAf4bPboEh5Z+8W6b3fPpgfbeBPFo21WOryiOTzYW2yRfq+JatZiy
	 KDa6iLI022ppQqo/Opt1iX0gal0i2T03xldBVyz98Lz3EDQEwCwUZE6xSAh/QpcZQlacD
	 JxHt5OZraWDMxV75eS6LKCqqdtIlch5hZwBmowUeUqOAW0mJREOCqdcwzh2rUKqsz/UYk
	 o4eIltGGsIy5okkzillBtpHRRM259lVLIB6H8r8b/vLRUQqdVi7sJr0ZT0mI8g0f8kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=W2S1tniYJcNwcELuYW+V2H+Rqy8+UsUNHQVMcl/KgOE=;
	b=qNUJMXkh1aYyXbalIDHDyu+bN1zhsNd/1CgbbjlthcjflS7EhRpu8i/uYbICv87Djg66
	 UF+uBK7V3ebTs/0jMYWAPORm+Y6t20/G3l5QZ8b5MLO2TXIWh5NY0SJuz9pNW5+69OLEB
	 7gVYs3XPAyv91qn0PvgSdnoefaiKknWcYq8IF10jPQlbOtk6mcFIYp7z8oiAFo20SM50z
	 EgpsDiSb8d9HZig+5cBm2vOp1vyc7YjmkoSAXmuMNjsFPKZJ6SKgmzHAcdaxVjAfR1921
	 C/4t4CKOC9Mj1gQ4Ll8bKp51wlQgbSrM26Ednhpc11Q52Jmfn4r4sxLe3IWJL0RNxMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vgr8ZLfI;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5DF3606A327
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 04:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5DF3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vgr8ZLfI
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921286add9fso46927456d6.3
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 20:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797135321; x=1797740121; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2S1tniYJcNwcELuYW+V2H+Rqy8+UsUNHQVMcl/KgOE=;
        b=Vgr8ZLfI+jnKnNg/7wxay/4Nn+ssz1UQnoMtN07VH/GD6j58UEsro0j1wuu1C239+B
         6veoA7CMc7ej1OT32SXF9A1g8x/RYrCwc6ajZb816pkiwFPLImi24SlTrz2aeKnhukQO
         YQPfZ/sVnkyVO2KGpAPvh6QwnCRItzYWguD19NziMwLEBcLqf5QQ++R30MJ+9sPhhuZy
         D+MFYsL4YzpcNNJRZFQtxK5RUxxuX91ajK/6kCne+X/gsHH+C+bG0kp3Ex3cPda7BTTD
         2/66tFczfqSQVGJmEeA8BnAK3LizT3iOKS/f8W/Yo2uGQHTuD9Upyy95RwENPKJc8JvJ
         C+mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797135321; x=1797740121;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W2S1tniYJcNwcELuYW+V2H+Rqy8+UsUNHQVMcl/KgOE=;
        b=YhLsIy07jjKRCyaB/od1C/q5QMEL3z7e2Al2on+XcoZ0yiw71JMs0r2VuPkSmMQcVQ
         XkixOJnjNcN3+uKzqrBeEkKwvroP2CGqD/Q52Kw1vxpVpFk9wnXUYz0AECkQtv2eXwt2
         VRkKAZT4vR8C+wnHj35CfWK9IEKVqTGs5pP7BbBPSmawp0i2QO9jJtnEuI+vp8xn43Bl
         0d4TRaneaEL+9gl1Jg4NY30tV8RISnyQ1uAlpDi9wZDdD0F4ZwmTpi/OCm69MImAUUq/
         OYfGdUke79b/9yVSEmhePW8+t2WnfJtesEyrNXC5e1Ql6TqHRCiAC3wVj7G3c089MV02
         GQog==
X-Forwarded-Encrypted: i=1; AL+hErGVW3fUgRxQPJSrMdMuOpxE2h4yGZT4wuuL4LME8ybw3EQ5adywqivdduttESeV0iqACM5A8gWTFa0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTpxUac28ZLVV+oLUb+RUkWihg1LwBRH5TPSH7fhOaqlEKCOyg
	r6OPYQzKXy/Tbh4ct8lRoMfH/K1vyBJYI068aIJIp0cHWcKYTp9DDFcEywdC38dwSEZLYVJi2ze
	LeELOObrgQg==
X-Received: from qvbqz23.prod.google.com ([2002:a05:6214:4077:b0:921:e165:46bb])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:2508:b0:921:32c6:912b
 with SMTP id 6a1803df08f44-923fc001487mr51857906d6.12.1797135320631; Sat, 12
 Dec 2026 20:15:20 -0800 (PST)
Date: Sat, 12 Dec 2026 23:15:20 -0500
In-Reply-To: <20261206-ptp-v2-0-2b0785e3c0e1@birger-koblitz.de>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206-ptp-v2-0-2b0785e3c0e1@birger-koblitz.de>
Message-ID: <willemb.3179fd2de9f7@google.com>
Subject: Re: [PATCH net-next v2 0/3] net: usb: ax88179: Add support for PTP
From: Willem de Bruijn <willemb@google.com>
To: Birger Koblitz <mail@birger-koblitz.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Richard Cochran <richardcochran@gmail.com>, Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Birger Koblitz <mail@birger-koblitz.de>, 
	Manuel Ebner <manuelebnerli@mailbox.org>
Content-Type: text/plain; charset="utf-8"

Birger Koblitz wrote:
> The latest versions of the AX88179A (AX88179A_HW_EC_VERSION >= 3),
> the AX88772D, which shares the same MAC as the AX88179A and merely
> has a different 100MBit PHY and all versions of the AX88279 support PTP.
> 
> This adds a complete implementation of PTP for these devices. It was
> tested on the AX88179A/B, the AX88279 and the AX88772E as a latest
> version of the AX88772D. It was cross-verified with an older version
> of the AX88179A.
> 
> Signed-off-by: Birger Koblitz <mail@birger-koblitz.de>
> ---
> Changes in v2:
> - Move all length manipulations of the ptp_info SKB queue with TX
>   timestamps into producer context to prevent races, age out stale
>   SKBs and cap maximum queue length
> - Use index i to access ptp_info buffer instead of reading 0 element
> - Fix error paths and resource cleanup in register()/unregister()
>   of PTP data structures
> - Kill work before suspend and make sure URBs are also killed,
>   re-enable work only when link is up
> - Use SPEED_* instead of ETHER_LINK_* on AX88179A timing
>   calculations
> - Fix endian converion of 32 bit writes for the PBUS
> - Use BIT_U64 for AX179A_RX_PD_PTP
> - Fix off-by-one nanosecond carry in ax88179a_ptp_adjtime()
> - Link to v1: https://lore.kernel.org/r/20261129-ptp-v1-0-8148c402beaf@birger-koblitz.de
> 
> ---
> Birger Koblitz (3):
>       net: usb: ax88179: Add PTP data structures and definitions
>       net: usb: ax88179: Add PTP Implementation
>       net: usb: ax88179: Enable PTP
> 
>  drivers/net/usb/Kconfig            |   1 +
>  drivers/net/usb/Makefile           |   2 +-
>  drivers/net/usb/ax88179_lib.c      |  20 +-
>  drivers/net/usb/ax88179_lib.h      |  10 +-
>  drivers/net/usb/ax88179a_devices.c | 173 +++++++-
>  drivers/net/usb/ax88179a_ptp.c     | 883 +++++++++++++++++++++++++++++++++++++
>  drivers/net/usb/ax88179a_ptp.h     | 244 ++++++++++
>  7 files changed, 1318 insertions(+), 15 deletions(-)
> ---
> base-commit: eb6d6c80d35449c27471b1874f13066c09a8964d
> change-id: 20261129-ptp-5cc2670802f5
> 
> Best regards,
> -- 
> Birger Koblitz <mail@birger-koblitz.de>
> 

Patch 3/3 fails build_allmodconfig_warn with two new sparse errors in
drivers/net/usb/ax88179a_devices.c (lines 1188 and 1202, restricted
__le64 * vs unsigned long long * comparison), which also blocked further
nipa checks. Please fix those sparse errors in v3.

pw-bot: cr
