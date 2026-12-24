Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798123956;
	b=mcgqgqzhumlC2mYGI4qnxbg2YgzkPzQqCWnB1tIHxW6Pakn23Tg1QrmzHvRT/awouxdr
	 M2MUqze41qzGF2nkbXQzTSOZUCgRQZx5AKROyCFXUmacIT+QNoXAYZNTBGR1QPIFmoWoE
	 IwZenfg9dxZUlg0lxOneYTcYv1Va4RWhgcphV6MBIuqW6XWbDeT22q6+L4QvxTFZck8/8
	 t7ujDzss6o17PeaevxAc01Tg4ScDmjHqzh1vJMSd7eDFRbtw9OFmR2/DT2g7pTfbYtnAs
	 dKMU4BuCugb29R8603jwRJ8Ypq7I/elXehTvAKbAZQ+N995Yj4McyfhygXdTDdF6ARA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798123956;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5u+neaQRVZt5QvEjtKq2P9KwCoPDgpICp8QvLLQUoKQ=;
	b=HLCzUHbaJ67C63U8SwyiQjjt/K/rE5ByynHORs1Qebq1yhUO3z2WEg2A38gO8PsVaRjq
	 fPft95ekVwhs1N8bVIcqBx2knL0dRfw0CufacpPu0eXJyQ8lFp5xmgUJ7OR04ubDhyZ6b
	 2txI+Bkw08G/ti3lRJowybG2j+3U3fO9rJ4Yd0HjWnnhAvsMAsKkIsfIbX0eWqSTowM5d
	 KRu2P0B02B4L1YDfIZvYCAR+LVT6ztRQWvoEF7sBgXoClxeTZb4tiU8O1ySxiTz1imIsb
	 W+n8mPCmCPQlHtYEhJA1LlTpMTXvI07SqWHaII9Gq8RZnOplpSx1qYSvChw9qvE1fmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpd1Jdrp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF57606A321
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 14:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpd1Jdrp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47D791F000D9;
	Thu, 24 Dec 2026 14:52:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798123956;
	bh=5u+neaQRVZt5QvEjtKq2P9KwCoPDgpICp8QvLLQUoKQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mpd1Jdrpcb0Y3/VOyuEQi090qNYOrcKPb5i7zu6oYatT030TpXofjDno38pUaGDeV
	 EWgRGzkoYpQ5tZtuAxruwVSa0m2F0gTeJhIZfzezpR1HZW3PG/3S2u1jpb9wucoCqQ
	 BqLZV/rjqbMTO6YrZfZKRbbeyFhOT2qAmE+ETI33wpDB8s/vv8fq28etE0REWn72LA
	 1YB3+NXpw2Zjl8yTzOKwU7LldvLCNqKEkKxm4SHcPl6ZALUEe2Uy9an+b89DXuy+mB
	 RnsPeP20dAqbjhsW5bUVeCUqY18vB7qlXEWZU5/KkMGHzbt6PA6hhI6px5IVHQZdT7
	 e6t+xacSZbT6Q==
Message-ID: <sashiko-outbox-287451@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 0/6] Axiado AX3000 and AX3005 USB Device Controller
 (UDC)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Petar Stepanovic" <pstepanovic@axiado.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261224-axiado-ax3000-usb-device-controller-v9-0-7f45ec1ce2eb@axiado.com>
References: <20261224-axiado-ax3000-usb-device-controller-v9-0-7f45ec1ce2eb@axiado.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 14:52:35 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("usb: gadget: udc: crg: Add ring and transfer management"): 2
  potential issues (1 High, 1 Medium)
- Patch 4 ("usb: gadget: udc: crg: Add endpoint 0 handling"): 3
  potential issues (1 Medium, 2 Low)
- Patch 5 ("usb: gadget: udc: crg: Add gadget and endpoint opera..."):
  16 potential issues (7 High, 8 Medium, 1 Low)
- Patch 6 ("usb: gadget: udc: crg: Add core driver and build int..."): 8
  potential issues (1 High, 6 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 3-6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-axiado-ax3=
000-usb-device-controller-v9-0-7f45ec1ce2eb@axiado.com
