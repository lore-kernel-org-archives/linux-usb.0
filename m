Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269394;
	b=yJqxrTa2Z03r6tH3naywMvrkS6+Z6aefw+dtzsdaadiE+BYxoqxyxl+BbY9XeB8V74kT
	 g9NTtABn3ELO1zmrLRH3acBlJlplniRi15YVhZKbGOZHu4fn6kKY5PiO5mnMm1QukODMy
	 wVvYrhG1r+bcBh3h8MiVKZw1Z2R5/AnagUayySmnMbXSBNmj4TeSYmz4Gvqhl25WTs4cz
	 AueDcYxNYGUVZejQ3eHCZFzS7lmXXXpFa88osHjXmsMjIjoMItsffjRWNEMN85JCyhMGY
	 O1AytPYOjdkt01s3zHI5EkjtB55WWXSRIQFvudJ2qRP5UC8vf2kl4DBI93s6Uu1BVWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269394;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=jbopgpLwyubXCMygltL2nNpLLZlGsNvJddfDY0VefCY=;
	b=BRURIW1NILuoGhO3mG4bghFcsxlPf5WncB+I1Q1URC+lIpMRlJLEKPd5EPt/drsIJ9x0
	 tkXMWCrpcItu0SrC9jdKAilEMLnTVow0VnD6oNahUfyDMDitGu1wwEDbHl64fEE2vuRJQ
	 G969M9TwNqryR1dqDuNm2yDq+8WvtZ/kj8JqVPGxbUsRb0M9J5d7Yv8dJBvlHtiMSGs3W
	 Pokt1/z7e5daA/8xsRTOJWtM8qs0etGXkLznICvCblYxGibMYhp20B/jMljxqayHHuCaB
	 +UIT0jlPJlkHy0zkaB7XFw3lR2DIRKAqHkJHXX2HoenN0EzvT0QhqJaYzqp1sv1jLOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=egMYqqeZ;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85DCE606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 17:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85DCE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=aloebbert@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=egMYqqeZ
DKIM2-Signature:  i=1; m=1; t=1797269391;
 mf=PGFsb2ViYmVydEBnbXguZGU+;
 rt=PGxpbnV4LXVzYkB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:gw4JC/SYDeAhEw3jOGCB7l0V6t/z
   zJWtjJoAtYhmZ/OQdvmRbMiLioIt0vtMjqEgVZLA6nPD2ggXbAqyDWPyiV4BDjEniacwPbemWnu
   5vTi4gGk0lfHEmAYrUxqBvt8KfqbpkS8gbbKHBbDzXpO8+jeOlqb/Wpq0Jv+vuYDL1M2SY21R9P
   91mDr1HKr8mkQzuNGu2moU9e58SlggS5na8zhfbrjC0YMIREuxUnW7f966YknOK2965uJo7O52i
   SJnpBnxGoYaJWr2M6M8P+ZbgpgLGN20MUFWZP6TgF6EOmPDvz4LFePZzNp3f3kFqQLd8jzh8IoK
   bgO2Y4/aMo0jJQ==;
Message-Instance:  m=1;
 h=sha256:
   SZzg0OcB8HuhMmElNuEQgxpbgt8riiSaClze2ec4hWE=:
   IyVlmySZNITUBbtOD0aSOnQATgytm0C9YfBPlybvcnY=,
  sha512:
   3zmBg2RncAiUA0qx/1JVNvte3lb7ReTYOm5XUnXxmuh0RharulBggvcobdb1O4GpHGjC+QYeWDx8SYCShdiZ0Q==:
   ROyGQiuh0rGdtUuCz+clV+ciVBNnxAdVFuGish3bU/bUmmcFUfhxo8M7+ZnM8VUmoUIZ9ZTAsOgLUMnytl0FOA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797269389; x=1797874189; i=aloebbert@gmx.de;
	bh=jbopgpLwyubXCMygltL2nNpLLZlGsNvJddfDY0VefCY=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=egMYqqeZO2aoWyRf8ubdBZVf9Kea/+o5ycXfmx3aN+HzezuU3PNnVeC8WH+WmCf7
	 ersYC1Mj9JMQwHqpHlxdvQ43r/FR0dyekVBPoYYye+FoLvCpvMdMZVcVnz6omsVr7
	 oTtHgcghni6hWCJlkvEUMyVpSEzOPhmZOl7XJiivnyJazr4QYF7bjLbfGiKHFMrT3
	 lvRZwEty4BZW620LjeXrV2qwcl9j9FnZn+NZy2VMoGGXCdAGdk65FZ7oJTqEeHvn5
	 lR3H1b78nXiVoGgtbQ9GZGj9Dc+1mEJhiXoNYxkXofMs9DSaoWZSmJ9PyakUbF2kw
	 ZJCr3rlcvIywNsIMMg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N33Il-1yOuAq0FFF-013Qsr; Mon, 14
 Dec 2026 18:29:49 +0100
From: Achim =?UTF-8?B?TMO2YmJlcnQ=?= <aloebbert@gmx.de>
To: Mika Westerberg <westeri@kernel.org>,
 Yd =?UTF-8?B?VHNlbmco5pu+6KOV6YGUKQ==?= <Yd_Tseng@asmedia.com.tw>
Cc: Chloe =?UTF-8?B?Q2hlbijpmbPmgJ3nqY4p?= <Chloe_Chen@asmedia.com.tw>,
 Mika Westerberg <mika.westerberg@linux.intel.com>,
 Jiayi Li <lijiayi@kylinos.cn>, Srinath Janakiraman <vjsrinath@live.com>,
 "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
 Andreas Noever <andreas.noever@gmail.com>,
 Yehezkel Bernat <YehezkelShB@gmail.com>,
 Mario Limonciello <superm1@kernel.org>
Subject: RE: thunderbolt: ASM4242 host DP IN not re-added after S3 resume,
 DP tunnel never re-established
Date: Mon, 14 Dec 2026 18:29:46 +0100
Message-ID: <beLuSUxrTM60pV6wBPEjcQ@gmx.de>
In-Reply-To: <f4bb61fbd78c4b928e5c1c2b531d3647@asmedia.com.tw>
References:
 <CC6P220MB7594715B4C665C693D05AE5059C4482@CC6P220MB759471.NAMP220.PROD.OUTLOOK.COM>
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
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Provags-ID: V03:K1:t4Q/LUPIjfo38MMWljHqu6BtGubOLKZb3IOrDvrX1Elh7WM4LHk
 4i6ZBK44RPyiMQmy87pF4FWXrCj7ixK2rX6u/OruC3N8VqjwtLW/3+Q7WGgZA40T+/SnzYc
 VFQkUzwUF1VJIcGVsoVre4vbW/LrTWIq/i9HJkrFH7Vd37O2WNDwDnV16h16GHm4sEN6edI
 7GS9gfPl4V2j5Iu8JNNyg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:45+nvrDgi1s=;ac2ES100VLNzmof8Htx9L7kcgJE
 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
 V4MwGPKDExGhdyEosuWgs=

Hi Yd, Mika,

On Friday, 11 December 2026 10:19:23 CET Yd Tseng(=E6=9B=BE=E8=A3=95=E9=81=
=94) wrote:
> On Friday, 11 December 2026 08:55:19 CET Mika Westerberg wrote:
> > On Fri, Dec 11, 2026 at 07:33:12AM +0000, Yd Tseng(=E6=9B=BE=E8=A3=95=
=E9=81=94) wrote:
>=20
> > ASMedia periodically releases formal ASM4242 firmware, along with a=20
> > firmware update tool, to OEM customers based on their feedback. Once=20
> > validated by the OEM, the firmware is distributed to end users through=
=20
> > the OEM's own channels.
>=20
> Okay thanks for confirming. Can you also confirm that the DP IN plug event
> issue when host router is enumerated, is resolved in the recent firmwares
> available to OEMS?
=20
> (I'm hoping we don't need to add any quirk code to the kernel)
> Hi Mika,
>=20
> Yes, I confirmed that this issue is resolved in firmware version
> 20260520 and later versions, a driver patch is not required.

Many thanks to Mika for reaching out to ASMedia and Yd for the confirmation!
Good to know that this issue is resolved since firmware version 20260520.

Unfortunately, not all OEMs always distribute this firmware to end users.
To my understanding the firmware is tailored to each OEM and maybe even to =
each=20
of their hardware models. Taking the firmware from another OEM is not an op=
tion=20
and might brick the board, or at least the ASM4242 USB4 fabric, correct?

In my case (Gigabyte X870 AORUS ELITE WIFI7, BIOS F13), there is no ASM4242=
=20
firmware update on the OEMs supporting web site. Instead, there is a hint:

"Due to different Linux support condition provided by chipset vendors, plea=
se=20
download Linux driver from chipset vendors' website or 3rd party website."

I contact the OEM and also noticed that Gigabyte has a vendor account on LV=
=46S=20
(Linux Vendor Firmware Service),  but with no relevant updates till now.

I agree with Mika that the best solution would be the ASM4242 firmware upda=
te,=20
if available, instead of adding quirks code to the kernel. Any advice would=
 be=20
greatly appreciated.

Kind regards,
Achim



