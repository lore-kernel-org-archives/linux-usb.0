Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975729;
	b=dvv+R9v9Ae5ETtD3EUrYz7dADzjKHLwtVwbKNYpkV8DPegi+m8p8ohSKfQiY9gKu5chI
	 LUVWxRiRv3sC8KFagAHgL6wiP2teFlx7ZGO2UpXp9dR7jfaWX6BejX/K+NTdsT8WPKOPR
	 MBY9mGRrmecCp0gcHz99XY38fCVANqG2Zvho4MIvYVdoUSqvMWLVuP8TYP18sNqWgRjgb
	 IoYFW2gBYzS6MYwDx+tn55yNwQl9CV7V/0il7KOo66OwRc7uu8s3g51MXL2qVppUsMeox
	 RFfB8crapargsbwhMMhftE9yvKljIdSvuultHwRsn7UzZA6b6cxSEBSNeexvalO348g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975729;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=4lFBjv6HPHGABgIODKT7uukAgvPvng/rbm8pIltHWLk=;
	b=vQswKfU8Mu6SUMb0QnnMEps8ooeCbv2IgivCT92KeM/9wEp226jl7nBuBF/DLE8gVzdu
	 W6RC+28rlNLLGNKTip7s2zyaHLepB5Jdq9cEDB5El9e3FJ5siIvThnVmx6wU98PpXMaLy
	 ndmq2Yb9JVmzqHAoTzHgTfGz7TbAZ23kfCLDos6Ls66DIVns3jjdy1S+6vJ9EQqMkND71
	 nDcz5EgCq+eAFXKhR/j+JBKKAPzOPdnjJMGgRe7JdQAy/F0mA6cI7VP+mDmtleeITzEkJ
	 ygkOdfX3CsKN+u+8O2oTt6dQnuX080g3TiqV2gl1Wm+kvbvgNGwCiXTumbnMDWjcusg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chtriaj5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429C3606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 07:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chtriaj5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19F141F0092B;
	Fri, 11 Dec 2026 07:55:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796975728;
	bh=4lFBjv6HPHGABgIODKT7uukAgvPvng/rbm8pIltHWLk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=chtriaj5RyaDdtbQmMc4y1HAP6ne9oX/81XNv2+ifxTwNC87yBt63R+lVDMmuzw1g
	 CQJAwRtd055pYqm+n7HRCmJRdJ83V7jwz71r819eJ3l5uwyIjTzWbKBeJRXvyzNsgA
	 gx9LNFxWCynwUTs8Zg0c3XEWGfG8XmLGAlcdpQC3fXoaBpfIkOXQCbaTV3AZvK6TfZ
	 D9L3GvhpfuVydx/OsxyFr4jliSQP8dpVQuZc9dtfCHbPuGxx8CHDd+0bx4JdvEKAU2
	 XG/rZ9iik+jjh8918UT5D1/MtlqzpCutRUbAobRfAjZuw5+HCUWzl/SIhkEAUgctPt
	 WCchZA1SXGLow==
Date: Fri, 11 Dec 2026 09:55:19 +0200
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
Message-ID: <20261211075519.GE14338@thinkpad>
References: <CC6P220MB7594715B4C665C693D05AE5059C4482@CC6P220MB759471.NAMP220.PROD.OUTLOOK.COM>
 <hN9_wFK2S7KjTWtlxi8d6Q@gmx.de>
 <b3d7e223-f12c-45c5-8ca0-a6d170a51587@kylinos.cn>
 <AhtXzdDHSnm27aSW957XQA@gmx.de>
 <20261208112607.GF3985361@black.igk.intel.com>
 <168628f8472f4f3a8c47edec310be427@asmedia.com.tw>
 <0af641c3533f49d6b03edd36de14d73f@asmedia.com.tw>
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
In-Reply-To: <0af641c3533f49d6b03edd36de14d73f@asmedia.com.tw>

Hi,

On Fri, Dec 11, 2026 at 07:33:12AM +0000, Yd Tseng(曾裕達) wrote:
> ASMedia periodically releases formal ASM4242 firmware, along with a
> firmware update tool, to OEM customers based on their feedback. Once
> validated by the OEM, the firmware is distributed to end users through
> the OEM's own channels.

Okay thanks for confirming. Can you also confirm that the DP IN plug
event issue when host router is enumerated, is resolved in the recent
firmwares available to OEMS?

(I'm hoping we don't need to add any quirk code to the kernel)

> Regarding Thunderbolt drivers for Linux, are there any plans to
> support USB4 Gen-T (USB3 Gen-T tunneling)?

Yes, it's being worked on.
