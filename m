Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386057;
	b=TkeJGMRlcFNBeWAqdKQ1tyknZGfEzPeMgJHa/Rg4WS1sbMc+mzEWeEPnHQC9y2nDnP9c
	 goFnl0r2viaFTE3Ue9meW982h7fdXnIU5/+bQkEi8F0vrwKes/OIhqVCqSNU5IrfCcPLx
	 2NQt/pSmIJQ4v+WDyfZrJrMTqrLzbPi/VK5GzSE86FarxpfKkb5h57oc7G14kto+yCGAl
	 Sv/5YebVtxO083oXXeaSVMWIJDCR2MBZxW3QvexkLaC7vQjNZwiE4o779Ymacer2fPQeZ
	 pSYmBuaS0se3njII5NiDyE0Vq6IpkSc+pjKOZDf98f4u8b/lM/3YlDbPhaIGReeUGVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FAoynNxiIfWEI5328lniKs43FyuUdbRQtuvHdNgiywI=;
	b=ckdsMivgEwA94aTMOtMwFCdSnUNk+S5e6yO0zuaUnJOxGAVAfzEdbllcS11076V/wiKk
	 TDAxO9mLZZrBFeGx3gaSV5+k1Tw+2lsAZ9lRSkfkekPBQv0U3hGNKzs4SowIFPzMypVln
	 RUEG0BfKoa8Cq5u4jbj6GWCInAuugCBZ6snbYgth3hMRtoKzxZy/jF5JV6KQ6Pvc34CJ4
	 ooUJ4RndgUwPP2hzXs8rv1jlnqcIsUSkLeZ81QGaXAqKMSNgyoaFF9B7XHDNrgezVzEg7
	 sMTXDqLkdAKY3+yuO+cOmYfkzcoG6PWBuo/djbSkdvcU/3SoEipyJPRF9t9iIHxXSWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kwhmVH2R;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CCFC606A31F
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 01:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CCFC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kwhmVH2R
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2c0e6653so269597985a.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 17:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797386055; x=1797990855; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FAoynNxiIfWEI5328lniKs43FyuUdbRQtuvHdNgiywI=;
        b=kwhmVH2RG/Ahq6cKu3+P2fqfJlSiSGnMqoJT0fHGvdEf6Uokl8v5prBGKBUfJBN/TE
         yMOGakTtplPMKtqAUiExu8xIbJ3FtoBE48DeqRgzALD+jLvrb+WGDfSxIzZNPs4zWQI1
         iKHr0xv31FFWgT/ahHrzHyzxUDL2RtElTZdZzYNrUNRnrdQv8HO9YlrNMP6E2EdrvAhQ
         Co5KSvKg2lVQUnrk3dBeLweP3zXaApbEdGZQ78iYF8f6MoORsz83ejvnLvMO4ZCiKl2q
         R2y4HCBm9r3sFSnM8dXMSYO2vuCmkFJr03Njr1G3H5iE4GY6inimgtczqkuc9/GRxO44
         s6MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386055; x=1797990855;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FAoynNxiIfWEI5328lniKs43FyuUdbRQtuvHdNgiywI=;
        b=Wp78xwQtXLp4Z3HfxzylR5jTyqyPVcCy57w6+UXZNe5QwuX9lKu8IAgsC8kp9SXjlZ
         WXzBs9ao8ku3raUU9dsFW4d1eXs1KqfHccSQ2gutuHXbnZuF2TIByA1uXwibd2WUhl+N
         Ix025Lm7iro8B6i7nQMQHFVZLbMvxqqG8Yo26pC7/WeKwphmQ0MnS7vd+CrdrQ9Xzacd
         Sl0Sxtb6kD2ro3tOlCypxYmPT5sSbHC5fr53L1bva6UpobKrfMGNaNnFLQhBQ1upzALs
         FtpGzvcIg/SryiFEjLDg8OCxv8o2uXxnWyX4/4Ir7VGo/pJjJOAr+q+6IifE2f/2lr2r
         weVA==
X-Forwarded-Encrypted: i=1; AL+hErGz3eKmccrl+HbcHpLRt/AxOwvKW1Sdkrsv9eyQJ1U1i+YUnTLjliFJRCkQl/Epcg+ouiy14Sz7p+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuIuB4o/l6C6WcaUYa/CHrkjqr+hD/Wwl3u4luX84WTReUHycg
	HAt05I3f/zvFvCwZbKsnbI+lMHMg4i16UJswXXp3+7IcPxXB596jzUKZuurOuM+oc6ia8kuYrd4
	Lt7sSBEDt7Q==
X-Received: from qknvu9.prod.google.com ([2002:a05:620a:5609:b0:94c:9bac:9957])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:8198:b0:93f:2ae1:ea06
 with SMTP id af79cd13be357-94d46a9c4a6mr162185185a.44.1797386054892; Tue, 15
 Dec 2026 17:54:14 -0800 (PST)
Date: Tue, 15 Dec 2026 20:54:14 -0500
In-Reply-To: <20261208-fcs-v6-0-373023f21361@birger-koblitz.de>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208-fcs-v6-0-373023f21361@birger-koblitz.de>
Message-ID: <willemb.12089b7e97c83@google.com>
Subject: Re: [PATCH net-next v6 0/2] net: usb: ax88179: Support NETIF_F_RXFCS
 and NETIF_F_RXALL on AX88179A
From: Willem de Bruijn <willemb@google.com>
To: Birger Koblitz <mail@birger-koblitz.de>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-usb@vger.kernel.org, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, Birger Koblitz <mail@birger-koblitz.de>
Content-Type: text/plain; charset="utf-8"

Birger Koblitz wrote:
> The AX88179A-Chip family supports reception of the FCS
> at the host. This is configured by enabling the AX_RX_CTL_DROPCRCERR
> flag in the USB-adapters RX-controls. For AX88279-based adapters,
> the flag has already been always set in order to receive
> complete frames, however, the FCS is not necessarily usable, as it
> is only part of the transferred up-to 8-byte padding area, and for
> some frame-lengths only 2 of the 4 bytes of the FCS are transferred
> to the host.
>     
> Note, that the AX_RX_CTL_DROPCRCERR flag has no influence on dropping
> of corrupt frames already by the USB adapter, even corrupt frames
> are always transferred to the host.
> 
> Add Add NETIF_F_RXFCS and NETIF_F_RXALL features for
> the AX88179A and take a trailing FCS into account for MTU
> verification when checking packet length in rx_fixup().
> 
> Also add code rx_fixup() in order to Count dropped packets and those
> with incorrect checksum.
>     
> 
> Suggested-by: Benjamin Larsson <benjamin.larsson@genexis.eu>
> Signed-off-by: Birger Koblitz <mail@birger-koblitz.de>
> ---
> Changes in v6:
> - Do not recalculate AX_RX_CTL_DROPCRCERR based on features in ax88179_set_multicast()
> - Correctly initialize set_multicast work and rx_ctl_lock on AX88179A
> - Cancel set_multicast work before stop()/suspend() stop RX
> - In ax88179_deferred_multicast_write() use locking to prevent buffer tearing
> - Use spin_lock_bh() instead of spin_lock() in ax88179_set_multicast
> - Also count packets without AX179A_RX_PD_RX_OK as errors when they are not dropped
> - Link to v5: https://lore.kernel.org/r/20261206-fcs-v5-0-b84878a684f2@birger-koblitz.de
> 
> Changes in v5:
> - Put all fixes regarding AX_RX_CTL_DROPCRCERR into first patch
> - Protect AX_RX_CTL writes via spinlock
> - Defer multicast register updates into ax88179_deferred_multicast_write()
>   work so that they can sleep
> - Link to v4: https://lore.kernel.org/r/20261204-fcs-v4-0-32773b612c81@birger-koblitz.de
> 
> Changes in v4:
> - Add locking for changes in rxctl
> - Include read-modify-write changes to rxctl in commit message
> - Add comment to explain AX_RX_CTL_DROPCRCERR behaviour
> - Link to v3: https://lore.kernel.org/r/20261201-fcs-v3-0-6c355917b17e@birger-koblitz.de
> 
> Changes in v3:
> - In ax88179_set_multicast() make sure the behaviour for the older
>   AX88179 devices is not changed
> - Improve error checking in set_features()
> - Improve lower packet length check to take FCS into account
> - Link to v2: https://lore.kernel.org/r/20261129-fcs-v2-0-f60d6b105a15@birger-koblitz.de
> 
> Changes in v2:
> - Do not clobber rxctl in ax88179_set_multicast(): read and update it
> - Use netdev_features_t for features in rx_fixup()
> - Do not include FCS trailer when NETIF_F_RXFCS not set
> - Count rx_errors together with crc_errors as per definition
> - Link to v1: https://lore.kernel.org/r/20261127-fcs-v1-0-0c4ede015bf5@birger-koblitz.de
> 
> ---
> Birger Koblitz (2):
>       net: usb: ax88179: Make AX_RX_CTL_DROPCRCERR setting chip dependent
>       net: usb: ax88179: Support NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A
> 
>  drivers/net/usb/ax88179_178a.c     |  6 ++++
>  drivers/net/usb/ax88179_lib.c      | 58 ++++++++++++++++++---------------
>  drivers/net/usb/ax88179_lib.h      |  6 ++--
>  drivers/net/usb/ax88179a_devices.c | 67 ++++++++++++++++++++++++++++++++++----
>  4 files changed, 102 insertions(+), 35 deletions(-)
> ---
> base-commit: eb6d6c80d35449c27471b1874f13066c09a8964d
> change-id: 20261126-fcs-afccb4a76dd1
> 
> Best regards,
> -- 
> Birger Koblitz <mail@birger-koblitz.de>
> 

Please address or rebut the unanswered Sashiko findings in v7, in
particular the High-severity autosuspend deadlock from cancel_work_sync()
in ax88179_suspend() (patch 2/2)

pw-bot: cr

