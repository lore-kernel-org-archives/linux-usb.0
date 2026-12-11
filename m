Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981878;
	b=3IlFh/vA1OU2nyz2kuyuWkKoXd0Ppcqk+eBxDAb9MKAq+62nWoZijKGhDh1AK2SALH7m
	 cLQpV2HLt5Nwm2rEOKtasVqZZDKEEaLkCOWOppy5/Fk/AxO7sz/LbSuB0lq0In6ntCnpF
	 jPckGrhurDcTrLbxq7alVjzpl+F3kWq7FyWBLvkwVcQiSqaLe03P0dnja8VCm++vmBlva
	 QE0Q68vBVWdQZe/4rO4kJKLABdJZK0z3T9cIyMYkNNFWfwPyx9jYJ10Ftl3sG81qolkzo
	 9dTBRi074mCsd0TVtjbjlNE6y96FJUVTYhREKJ+vg136EzMlZTooS5ZVLrRA+BPSemQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981878;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Ieimfwm5i4US3KEsSRwAXtW2YSwkEWz1RjZj8x4kIc4=;
	b=tuI84cGlrQan7uoBwTC+tOMpOwySmKo3BoE+bR+PZUWhTEHeBLf7P20dho/2ENgmqYtU
	 D+E1SeFZpwWmPpPKHUWKO8bN3ROZ+KlB/r/2snezVe9nqCt9ovqhYoHSNSmibra2cPvnX
	 NdUGQ3KPTmMPvUR/VKWPNl48MGo0OBN2f9Pg8eK2EsNEB2cKVvRM4obgNrUku3uxy4XN1
	 0u2F9aX2jqtmFrIZJadWNhj3A6mVkNtMS5TEKJOjG+x1HGfH02EaauIVysqLZ5vAFmGca
	 /iHoRwI4PnKcSl5QPdYe12cHZE5K2pxQ/dhKGEWlAK/OHKi6f7EhL0Z3PmZdn1lr0sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d/Bapzym";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35801606A325
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 09:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/Bapzym
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DBAF1F0092B;
	Fri, 11 Dec 2026 09:37:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796981877;
	bh=Ieimfwm5i4US3KEsSRwAXtW2YSwkEWz1RjZj8x4kIc4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d/BapzymYeHPzyk4e84w/cJJFYzCFk2amVfFWOIpozvLGO2NuGkm+PCgfrPXNtcfI
	 jWB/rL3hCguPx5Td0hqMAKErVo6clJ5mRJ4XaTK7f/4xmmVDidR0oBpfxwSZ6xnO2F
	 P7svy2k9JUX42Bg2XEPdhTrKhs9pMfsoxfj3FM4qT8tePehCmRB2THeTlR3JXTmgPw
	 cmqSb7wFJ2vidiJkHYwgVC2JwBmsAKkXqexxv7W7p6h59+WEBOB1EuWf9XOcLwoAHA
	 wJl/mDxwVCeBoPGwEXiXW39WO+l97zpwZvOQBj86TlTcXw34pZKwGWuiTS9y0Aa3/4
	 5HUA5T22urdAg==
Date: Fri, 11 Dec 2026 11:37:46 +0200
From: Mika Westerberg <westeri@kernel.org>
To: Yd =?utf-8?B?VHNlbmco5pu+6KOV6YGUKQ==?= <Yd_Tseng@asmedia.com.tw>
Cc: Chloe =?utf-8?B?Q2hlbijpmbPmgJ3nqY4p?= <Chloe_Chen@asmedia.com.tw>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Achim =?utf-8?Q?L=C3=B6bbert?= <aloebbert@gmx.de>,
	Jiayi Li <lijiayi@kylinos.cn>,
	Srinath Janakiraman <vjsrinath@live.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	Andreas Noever <andreas.noever@gmail.com>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Mario Limonciello <superm1@kernel.org>
Subject: Re: thunderbolt: ASM4242 host DP IN not re-added after S3 resume, DP
 tunnel never re-established
Message-ID: <20261211093746.GA453613@thinkpad>
References: <CC6P220MB7594715B4C665C693D05AE5059C4482@CC6P220MB759471.NAMP220.PROD.OUTLOOK.COM>
 <hN9_wFK2S7KjTWtlxi8d6Q@gmx.de>
 <b3d7e223-f12c-45c5-8ca0-a6d170a51587@kylinos.cn>
 <AhtXzdDHSnm27aSW957XQA@gmx.de>
 <20261208112607.GF3985361@black.igk.intel.com>
 <168628f8472f4f3a8c47edec310be427@asmedia.com.tw>
 <0af641c3533f49d6b03edd36de14d73f@asmedia.com.tw>
 <20261211075519.GE14338@thinkpad>
 <f4bb61fbd78c4b928e5c1c2b531d3647@asmedia.com.tw>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <f4bb61fbd78c4b928e5c1c2b531d3647@asmedia.com.tw>

Hi,

On Fri, Dec 11, 2026 at 09:19:23AM +0000, Yd Tseng(曾裕達) wrote:
> Hi Mika,
> 
> Yes, I confirmed that this issue is resolved in firmware version
> 20260520 and later versions, a driver patch is not required.

Great, thanks!

> >> Regarding Thunderbolt drivers for Linux, are there any plans to 
> >> support USB4 Gen-T (USB3 Gen-T tunneling)?
> >Yes, it's being worked on.
> Is there a draft version available that we could help test and revise?

It is still internal, far from upstream quality ;-)
