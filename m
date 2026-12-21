Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859108;
	b=Jh8X4WxyWIm2XzteeTAishlVTTmG4xGbn56oOvWH655UzZtJw4K585NkxHwJEY8k/5gH
	 0fOx2QhTzgANyRzDTW8LONqLY5MJWprganAQOcyZiEeYAr/uoTwCLhlTIrRIdV62cbpZn
	 1it8ic58xt6Xcgq3UlIr5CvVV1GyOhA4bf7jMKxfLg0bn2bSLvt3JkjNuhcxeZIILnLn9
	 rOglqWm2FpYixwMxAS9arUPM4ZMdGND7oG+cDmHFoX8Z1ZvdS38d4vs8TSJ7qxFLQoG2u
	 C+UG7pXI6eYhRrwsTs/eKBrWcqw8zRnVMuJ1tbSUNGtagravoQYbSImikS0t4bXB2DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859108;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=lb623TuepE/rKwKcGO3SUQbjs2A4E2m/oxwbG+xUGZM=;
	b=JZQcDNAVKbOZRfD6IDV4Bazl+yyDv+1UoFfJGEXSu9G2/kDNDi2kA6Rmv1ZEpUbKD9Fn
	 n588CHsOctzVnQ7gnHo+UZh0gg+0Depvl/n/3JH7gk9rmXwQ3eNGJ1CzUw39F98pimOb/
	 qWIqwBi4MVNlKDohm7P3GW3BVHb6dr+tgUD/jcg5MUyxh97g3mPl+cp6I7GaAEBgIlVeD
	 iXWcmxp+zZsuGh1CrtkZ7Xob8PjnN0CfvTCSCiwCTk3a38D7Y4NLjePx+IjG0NMjavrnh
	 QFJYms9KyWvxBS/VYbkGBvh4v3hHUajT70YLnaupDiNw/FTxCEfrr0nFOd07xOejvmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+9xEj7H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C07606A333
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 13:18:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+9xEj7H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7290D1F000DB;
	Mon, 21 Dec 2026 13:18:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859108;
	bh=lb623TuepE/rKwKcGO3SUQbjs2A4E2m/oxwbG+xUGZM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F+9xEj7HqUKgcccHbeXjym60pcyPsaIwlF+zEPsek21YK6WaU7mPXTN9aF2ookTOi
	 xX4sa1x/+B2udTCPqdutrCP87xKkYJCHGxPhjnBwW7NQMXRAFLolZxTLKFiBsb0/XI
	 mHESJE0IqOjQfEkf5oY5fss4GJ2hfgJEeK9prP+xkG9ZwzZRFlDGrI52P0lzr+FUcp
	 G3aPeNsOMsELpdymULVJCvKRzi1eW4TqYoQsREFvqnOKYUlHnkI+CoT3sN+NgtrnUH
	 m3bUEe95SlpXMKcKp2mhPCt8Hxs8fCrncCYXFrBRYQh0dpMEcYFCVB30YGh7CNLOaL
	 V+UgHktzG4GUw==
Date: Mon, 21 Dec 2026 15:18:24 +0200
From: "westeri@kernel.org" <westeri@kernel.org>
To: "Hu, Yuran (CW)" <yuran.hu@hp.com>
Cc: "andreas.noever@gmail.com" <andreas.noever@gmail.com>,
	"YehezkelShB@gmail.com" <YehezkelShB@gmail.com>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"chunfeng.yun@mediatek.com" <chunfeng.yun@mediatek.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"Gagniuc, Alexandru" <alexandru.gagniuc@hp.com>,
	"Yu, Zhiwei (Thin Client Linux)" <zhiwei.yu@hp.com>
Subject: Re: [PATCH] thunderbolt: Allow link retraining on system resume
Message-ID: <20261221131824.GA11385@qnap.lan>
References: <MW4PR84MB13699F59DA73CE3786AC2162EF5D2@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
 <20261218130623.GA13546@qnap.lan>
 <MW4PR84MB1369EF0EA3CEE406AF8BB3A5EF592@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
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
In-Reply-To: <MW4PR84MB1369EF0EA3CEE406AF8BB3A5EF592@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>

Hi,

On Mon, Dec 21, 2026 at 10:20:23AM +0000, Hu, Yuran (CW) wrote:
> Hi,
> 
> > Did you use the same cables or you varied them?
> 
> The cable is captive on both dock models, so I could not replace it
> independently. What I varied was the host and the dock model: the issue
> reproduced on three AMD hosts spanning two SoC generations, and with two
> HP Thunderbolt 4 G6 dock models, each with its own captive cable. I did
> not test a separate passive cable, so I cannot rule out a cable-quality
> or PD/retimer problem.

Do you have chance to try Intel host as well?

> > Does the same happen if you put the domain into D3cold runtime (aka
> > runtime suspend) and then plug in the device?
> 
> I tested this once on an HP EliteBook 6 G2a with an HP Thunderbolt 4
> 100W G6 dock (NVM 45.83), using the unpatched stock Ubuntu
> 7.0.0-48-generic kernel.
> 
> After unplugging the dock, both USB4 controllers runtime-suspended into
> D3cold. When I plugged the dock back into the same port, the link came up
> on the first hotplug scan, about 0.77 seconds after the controller
> resumed. There was no UNPLUGGED/CONNECTING retrain sequence. The dock and
> both 0x1da0:0x8835 retimers enumerated normally.
> 
> I then ran an s2idle cycle immediately after that enumeration. It failed
> the same way as before: one UNPLUGGED sample, nine CONNECTING samples,
> "lost during suspend, disconnecting" after about 1.04 seconds, and
> link-up about 4.1 seconds after resume. That was one run on one
> host/dock combination.

Hm, okay that's essentially the same flow from USB4 perspective.

> > Can you share full dmesg with the issue reproduced so that you have
> > "thunderbolt.dyndbg=+p" in the kernel command line?
> 
> I don't have a way to publish the full log at the moment, so I'm
> including the relevant lines. I enabled thunderbolt dynamic debug by
> reloading the module with "modprobe thunderbolt dyndbg=+p" and
> re-enumerating the dock, not on the kernel command line. The kernel is
> the unpatched Ubuntu 7.0.0-48-generic.

That's fine.

> First s2idle resume after enumeration (timestamps in seconds; seven
> identical "link is not up" polls omitted):
> 
>   [292.094282] PM: suspend entry (s2idle)
>   [338.153681] 0:2: is unplugged (state: 7), retrying...
>   [338.261141] 0:2: is connected, link is not up (state: 1), retrying...
>   [339.093692] 0:2: is connected, link is not up (state: 1), retrying...
>   [339.197495] 0:2: lost during suspend, disconnecting
>   [342.223747] 0:2: is connected, link is up (state: 2)
>   [343.732611] 2:3: is unplugged (state: 7)
>   [343.732739] 2:5: is unplugged (state: 7)
>   [343.732869] 2:7: is unplugged (state: 7)
>   [344.487868] usb 8-1: USB disconnect, device number 8

This one here (usb 8-1) looks to me that it's the USB 2.x that goes over
the same wire, can you check? What I'm after is if the whole link stays
down, including the USB 2.x and not just the USB4 part. They are
separate and it's good indicator if there are electrical issues.

>   [344.549393] PM: suspend exit
> 
> Plugging the dock back in after both controllers had runtime-suspended
> into D3cold:
> 
>   [1605.006520] 0: resuming switch
>   [1605.780768] 0:2: hotplug: scanning
>   [1605.780891] 0:2: is connected, link is up (state: 2)
>   [1605.822991] thunderbolt 1-2: new device found, vendor=0xf0 device=0xbaf
>   [1606.557841] thunderbolt 1-0:2.1: new retimer found, vendor=0x1da0 device=0x8835
>   [1607.396225] thunderbolt 1-2:1.1: new retimer found, vendor=0x1da0 device=0x8835
> 
> The next s2idle resume then failed the same way, with one UNPLUGGED
> sample and nine CONNECTING samples before "lost during suspend,
> disconnecting". I can send more of the log if that would help.

I would like to see the whole dmesg (remove all the identification líke
UUIDs if you don't want to share them). Full dmesg is important to see
the whole picture and also what people have in their command lines. Most
of the time I see pcie_aspm=off that pretty much disables native PCIe
and causes all kinds of weird issues, I don't think it's the case here
but wanted to mention.

> I am not claiming a root cause. The patch only avoids treating the
> retraining window as a lost downstream router on system resume. If you
> think this points to retimer or PD behavior, I am happy to test more.

I would rather figure out what is going on and hopefully fix it then in
the correct place, not add workarounds that may hit us back later on.
