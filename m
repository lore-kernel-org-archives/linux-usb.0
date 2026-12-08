Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720282;
	b=y97egFTQ76KJup9M6EVkPN8iXd06s73HSMoMQBYp/mrmTaDLJWfhO6L0np1KOeT3E3BY
	 2R/Ka1bzygSXAACsDljizTSRhvayZGymZ8ki6ybvoPtjlJThZeLPRPt3vCpUb3GJSiphW
	 N0RzfWpOSZ8GHapkXCLBohbRPj60jbYAWpwrBGwbH+GDSwCYEOE9Whx033Xzgd4h5r0g0
	 nFD2xxgmOjlLL+S/SNnYwatUYZFawn7qu00o8iOeRlAYD5DxnT27wGsILG53siHV7j9Cl
	 GuR0ShCJUohlHcMueAPnkCaIsa037DYhK2LOK8FiKVe5Ut4SZHZH4F2tiZ1IAwyWdZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720282;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=/RGpjHf3YnWtvDFwk5xRsDtZyCXznjwCjhd3Iw9WGbw=;
	b=BcYArqDKT+xYRU0GBmofPImXoC5NtCDABV4f48a9SehsZ0fCMg8sv2i+2sHVrBYCTb3t
	 upwCV2VDmTtsJhBsZndvceqnHO3O6RTF6uXelec/zV53kn6+L/IEgfCet3Rk2yEsLSJAT
	 lSl9DrzWpbB81CGZDSe/pzGYI9IO6wPjZb4ps8Bbjxnmrr6nGzlh482+gJ8zMmgWb2h3Y
	 DDuZeYZyJ9vkFS4qO4Lktx3j/uZczMK9bJY9NuOye/+VO3whLwe2JItMxgPEQa91XYEi4
	 gicGz/rXmcJv2xRqk50/l8c+gcUQWKRVCODbZNuf3K37mDEd1LUsVm9HgM+lFjXRyxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=oQdpPDax;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C156D606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 08:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C156D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=oQdpPDax
DKIM2-Signature:  i=1; m=1; t=1796720279;
 mf=PGFsb2ViYmVydEBnbXguZGU+;
 rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:Rg4lqxaqpzAg3LZNP4InEfwOsLWD
   GGHZyAW2iJyiBvKVtq43s8cN9paYEnoSRHAu10xIbjtbenbWmN82XVd+m/LRxRg91GDz6UdjUXw
   430MHvT1JOua4i6SJJ09aPChj0n4Zv+0g5R8VoOj24n76eiqd6gun3TjpZcYOQmdWAy0Av29ltG
   zY5w/K8mwSwssJySwJWPW3DgZKpaT+u7V7OLXkjHK+vHyaieRQwGWMzFOjONycpEX7e90q48XQH
   Z+Ii9LcZDDtMMG3WKBmwfDL23ZDGU7hFbtNDygSYrrxocGnVqZ8f5nNiNJtdNjl7FO+c5J7KKm+
   n46ZJQnFDununQ==;
Message-Instance:  m=1;
 h=sha256:
   N7FjhdBHLZgyzQOikifz5UlT02b/XyV8Hob+TSJQNsk=:
   /RGpjHf3YnWtvDFwk5xRsDtZyCXznjwCjhd3Iw9WGbw=,
  sha512:
   offcM0wjvhOLp/1NxMva72fEZQayKrnO3uKMVMkVmjb9mnlGchIdiWO/lZiGQJ7cK3OvU/djW6qSdx74q/n0cw==:
   Jv3tg6wc0/2RFjOn3bmPEjy0ZQzsu2Ho5RyD6bGY4r/YhiMzuWPOkBdIP5cBi2lUeAxxFX1tobR9TibzHX529A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796720279; x=1797325079; i=aloebbert@gmx.de;
	bh=/RGpjHf3YnWtvDFwk5xRsDtZyCXznjwCjhd3Iw9WGbw=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=oQdpPDaxxe4k2/3ub7HULUt6ZQD4BC2Sm6C4hgkjKr/xuNee0Es1IJ9tva/8RgM6
	 52yjCmhh5VAC45AMdQWEF9EFKRYZN+Z6WZGWiVZu2t0cCW2ovttTuybVXafnqA5qB
	 BDdBnDhM6A4kh6Np6WX9stQi4euJf6LPxIQ36NRfy9Es1AyXTtCeHX7xAA6cTBU+4
	 0uX7XLKZrITPy9z9EfOHIjjHbeWNdeNEo47XPi0zbHjz699dVTu4zSTz6odTipopH
	 diaxwCPWOqjTZdJYeUulBdkKo/UzCkETtzQlcSt47vtEp8qNvX/g2aGmydKqKwHdw
	 xnhWXVLg96p+UJy26Q==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MIx3C-1xu2bF0z5W-00Mgs4; Tue, 08
 Dec 2026 09:57:59 +0100
From: Achim =?UTF-8?B?TMO2YmJlcnQ=?= <aloebbert@gmx.de>
To: Mika Westerberg <mika.westerberg@linux.intel.com>,
 Jiayi Li <lijiayi@kylinos.cn>
Cc: Srinath Janakiraman <vjsrinath@live.com>,
 "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
 Mika Westerberg <westeri@kernel.org>,
 Andreas Noever <andreas.noever@gmail.com>,
 Yehezkel Bernat <YehezkelShB@gmail.com>,
 Mario Limonciello <superm1@kernel.org>
Subject: Re: thunderbolt: ASM4242 host DP IN not re-added after S3 resume,
 DP tunnel never re-established
Date: Tue, 08 Dec 2026 09:57:56 +0100
Message-ID: <AhtXzdDHSnm27aSW957XQA@gmx.de>
In-Reply-To: <b3d7e223-f12c-45c5-8ca0-a6d170a51587@kylinos.cn>
References:
 <CC6P220MB7594715B4C665C693D05AE5059C4482@CC6P220MB759471.NAMP220.PROD.OUTLOOK.COM>
 <hN9_wFK2S7KjTWtlxi8d6Q@gmx.de>
 <b3d7e223-f12c-45c5-8ca0-a6d170a51587@kylinos.cn>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Provags-ID: V03:K1:pf1eSVnqgQOId4OyP2t1VfUu08Uw2TCJE+hTkUu4Jwcc9XJAyvS
 Xp7B3MUU8+iSpgGZ4MUcEVc/jMNuTqfahQtw3fFYp8+bAER3F0Mjpdnrctpb/GAtab2P0DV
 1ZHwtEprULV3Ia7saPLGTeBgTvwai4KeI0fpFchxO4HuQni8EDiEC08FeaFbAsZjX3ovv2E
 Ds2d59o6BS34/eWqx5m4Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:4vZBd0SirPs=;nZhhxqXg8V6YtXUU+J+ASXolUAS
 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
 ==

Hi,

On Tuesday, 8. December 2026 03:09:53 CET Jiayi Li wrote:
> Hi,
>=20
> =E5=9C=A8 2026/12/7 20:13, Achim L=C3=B6bbert =E5=86=99=E9=81=93:
> > May I ask: how was the ASM4242 firmware update supplied in your case?
> > - was it part of a BIOS update?
> > - or was it part of a driver update? If so, for which component (chipse=
t,
> > USB, or anything else)?
>=20
> I checked with the OEM. They got the ASM4242 firmware from their
> distributor as a standalone image (NVM 200012.250811) and flashed it
> directly using a hardware programmer.
>=20
> Best regards,
> Jiayi

many thanks for the info and for checking with the OEM.

Best regards,
Achim



