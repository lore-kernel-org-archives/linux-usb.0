Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031020;
	b=KVUvJRjBD6f2QEDD62ZC+DmZozVUhhTYyZCmBuUgn3D6/hn1/0V+99D5Eh3ZHNg0ub+s
	 8zrSPD77XfAV1NVgX6Zmb5So2bNREPaakwkUrevGajVSJ3iXbzK1mxFkb5YTRfNFOSZv/
	 XLm+/3BOWO1+0s9zEo5UTfW7tVbrvVzTMp5k2t8qwt91JIZvuq/dIPrZ9dJKYvfMPkduX
	 1qhM74vRtkOu8RdO02b113b4/d2jtFUDxjULTUe5ZHcKEuAjtXKTTK9crqu2wqDdplWGe
	 sghziQ4wxWfIDseLYebelxnVa/TU38CHRYtJvFjDz4j3oIMepCzDOiHTiMMpMDSpO5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031020;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=XKn3nRtTvXqpjnVUObos/d0YtpVVaFaqTA7DubGHxkE=;
	b=r5AITryu4RKgGYGz6jBZ+0E/0rRdDPwlQGhwVvC8mrNoC0nLXz1VvxMAYOq7789ACjQ+
	 0w8+B5dJri+jtNgn3B6u2q9I/5UCzGhjQVYrobdagEMw2y79umw0GO06sIT6rdPox5zd+
	 nFejgYpY/t15b5ecZLLv40A9+FTebYcqulhJ4Vu1zrPR6xNENgHU1fKmXz0jYTe57gtq6
	 yJ8URG82n1xDX3HtXV/ePBQ2EKahpDFiEMUwY2I+aMS0C+7pY5YneZfInwlvpxy7xBWRO
	 Meyv7K/V1QWaskWShlIHipj+3DRdNu4r0/A89lFBZUtQo583ItvbKM2QgHS9dRYkt/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZlO5adM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644D6606A33C
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 09:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZlO5adM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93AC11F00897;
	Mon, 30 Nov 2026 09:30:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796031019;
	bh=XKn3nRtTvXqpjnVUObos/d0YtpVVaFaqTA7DubGHxkE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oZlO5adMzIE/tr2d4zLk+U222+F5/b+aF7Ivc0roRprdAA2Wh6tskRNU9eR5yGnUm
	 QnBzKKurOoC92aSupKNHIjSu3Sqmp9WkqTeGlb0FQGR725PW8T4caOvueBaHVT6GRZ
	 VUmDVESpygy2lvpdwGZiknrGvVBahA0f+If6pKqE1gmdju1vA2rJbl2eFwAEcNEx++
	 MNtUQDHBlaEI+dhNkDqWeNReLA3LRFcPvQ0ihJoB0q9eNCaHoJSkmr28cjkr3kXRJo
	 LRNT4WnSR/L3dWaojtbf2RnVjEDPbI/RCitBAUmJB/K4WhUyl4NToZl0+F+jhgnjeG
	 nS/FIRtDig7GQ==
Message-ID: <sashiko-outbox-240775@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 1/3] net: usb: ax88179: Add PTP data structures
 and definitions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Birger Koblitz" <mail@birger-koblitz.de>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261129-ptp-v1-1-8148c402beaf@birger-koblitz.de>
References: <20261129-ptp-v1-0-8148c402beaf@birger-koblitz.de>
 <20261129-ptp-v1-1-8148c402beaf@birger-koblitz.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 09:30:19 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: usb: ax88179: 32-bit shift overflow in AX179A_RX_PD_PTP
  BIT(56)
--

commit b639231242b9a5584ff7eca0b050d1ec24065223
Author: Birger Koblitz <mail@birger-koblitz.de>

net: usb: ax88179: Add PTP data structures and definitions

This commit adds a PTP pointer to ax88179_data, defines PTP-related registe=
rs
and RX descriptor flags, and introduces 32-bit USB register write support.

> diff --git a/drivers/net/usb/ax88179_lib.h b/drivers/net/usb/ax88179_lib.h
> index 401c0bed3d28b..0a73111c0211b 100644
> --- a/drivers/net/usb/ax88179_lib.h
> +++ b/drivers/net/usb/ax88179_lib.h

[ ... ]

> @@ -261,11 +263,13 @@
>  #define AX179A_RX_PD_L3_IP		0x20
>  #define AX179A_RX_PD_L3_IP6		0x40
> =20
> +#define AX179A_RX_PD_HDR_CRC_ERR	BIT(7)
>  #define AX179A_RX_PD_VLAN		BIT(10)
>  #define AX179A_RX_PD_RX_OK		BIT(11)
>  #define AX179A_RX_PD_DROP		BIT(31)
>  #define AX179A_RX_PD_LEN		GENMASK(30, 16)
>  #define AX179A_RX_PD_VLAN_SHIFT		0x20
> +#define AX179A_RX_PD_PTP		BIT(56)

[Severity: Medium]
Should AX179A_RX_PD_PTP use BIT_ULL(56) or BIT_U64(56) instead of BIT(56)?

BIT() shifts an unsigned long, so on 32-bit architectures BIT(56) overflows
a 32-bit shift count, triggering a -Wshift-count-overflow compiler warning
(or build failure with CONFIG_WERROR) and failing to match bit 56 of the
64-bit RX packet descriptor.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129-ptp-v1-0-8=
148c402beaf@birger-koblitz.de?part=3D1
