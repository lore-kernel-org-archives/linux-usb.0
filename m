Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516681;
	b=zdmWtM/eIFmFZDifuLR7u6syDH1xzA4bOdapewG70xluUWh3Is7TXodSyBL0D2BpkFXj
	 FWSGbzBX5g+YyZVkxDezEJNNQrvTovdSfWzC8oB9hOE9mdVB7R08l6QRhLPAMAnfnLDXB
	 lLm960PD5G1cuEjn04Gx95sKurah9CsIJc8589CllEfjrl56G1C78EKbhtuvdqzuvUlNQ
	 HxjY3Gkn4xiqiyXpja21WDCxfFG3xdHN6MajNiaqYltpAfGLXvtyNzq/QgBc4ffus22gH
	 OV0f60CW7J6ZqfSO9Fw1BQ488rh8DlpSTRP3wvL1MY/1twoHBflLeTGspZBChxV9NNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516681;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z5Z5eQKFt3fE400nSYeC9foLLnOb2S2xzk60NWHhOJ0=;
	b=m7Qm+/07WaTUevJak46RvJSTP1zVuZMRuXepJt7IA//W6qotLYul1wQZo4gxUjqJB+hs
	 Um5wRJcQCShaR1beDO82qsoA8iR5VPBIH7MeG/xL6pxroaEEipwSyVGFWg8/XEMY14elg
	 KFQ0z35M40mF4zivjXv4nZ6ZfciIplI6DOmio0for/uelbK1qn2NXtUME8tf6Rtv+pyts
	 FCGmkJGVUp6QA8y274K4Hy6DQrI0ugAmT9kJQVGkeT3LFoQINVG19Qx1ddnC19hFERVML
	 6KX/TAk32cPmYEJ9fdmRSDUqCjNKdLRSDbHnHkCxbvRo2DDE00+QHY3LdEvgq8q5kMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ya.ru;
	spf=pass smtp.mailfrom=ya.ru;
	dkim=pass header.d=ya.ru header.i=@ya.ru header.a=rsa-sha256 header.s=mail header.b=kkvXMeg4;
	arc=none smtp.remote-ip=93.77.172.89
Received: from forward504e.mail.yandex.net (forward504e.mail.yandex.net [93.77.172.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09ECB606A339;
	Thu, 17 Dec 2026 14:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09ECB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ya.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ya.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ya.ru header.i=@ya.ru header.a=rsa-sha256 header.s=mail header.b=kkvXMeg4
Received: from mail-nwsmtp-smtp-production-main-11 (mail-nwsmtp-smtp-production-main-11.yp-c.yandex.net)
	by forward504e.mail.yandex.net (postfix) with ESMTPS id 4A503C03AE;
	Thu, 17 Dec 2026 17:11:10 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-11 with ESMTPSA id 9BbHR93ewOs0-aUHcQgOY;
	Thu, 17 Dec 2026 17:11:09 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ya.ru; s=mail;
	t=1797516669; bh=Z5Z5eQKFt3fE400nSYeC9foLLnOb2S2xzk60NWHhOJ0=;
	h=From:In-Reply-To:Cc:Date:References:To:Subject:Message-ID;
	b=kkvXMeg4H7upciUR8LM1M405hqHu9hzuEwT882FhlpKUlGWi99ASQuoI8ZUPC3d3q
	 AwMrySEShaN/YTOnVjkiiJLcUWy2XWzMpTG645trsWSRAzCTKhqA8uoLvALvn7OdM/
	 qyWkqixFuuRSMSl17GmA2jW3tBlC33x/xrefA4VY=
Authentication-Results: mail-nwsmtp-smtp-production-main-11; dkim=pass header.i=@ya.ru
Message-ID: <9c83aad1-0c60-4d42-8f68-b7787ea1cf23@ya.ru>
Date: Thu, 17 Dec 2026 17:11:09 +0300
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: cdc_ncm doesn't detect link unless ethtool is run (ASIX AX88179B)
Content-Language: en-US
To: Dmitry Sergeevich <desmitry@gmail.com>, Oliver Neukum <oneukum@suse.com>
Cc: linux-usb@vger.kernel.org, netdev@vger.kernel.org
References: <CAB6ZMDxrpiidWWaRKa4C1B5rOVJCR9b1oT0YjhB-=V-GCuoyow@mail.gmail.com>
From: WGH <da-wgh@ya.ru>
In-Reply-To: <CAB6ZMDxrpiidWWaRKa4C1B5rOVJCR9b1oT0YjhB-=V-GCuoyow@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 17:24, Dmitry Sergeevich wrote:
> Hi,
>
> This is about the report from November 2025:
> https://lore.kernel.org/r/1c3f0582-4c92-41b3-a3db-5158661d4e1a@ya.ru
>
> I see the same problem with the same chip (0b95:1790, bcdDevice 2.00),
> and on my laptop the cause is USB autosuspend: the adapter is suspended
> before the link comes up, and it does not wake the host when it does.
>
> TLP enables autosuspend for this device (power/control=auto), and my
> autosuspend delay is 1000 ms. I polled sysfs while replugging the
> adapter. Times are relative to "register 'cdc_ncm'" in dmesg:
>
> Autosuspend on:
>    +0.7 s   control=auto, runtime_status=active, interface up, carrier=0
>    +1.8 s   runtime_status=suspended, carrier=0
>    ...      no change for 39 s
>    +41 s    I restart NetworkManager: runtime_status=active, carrier=1
>
> Autosuspend off (control=on), same port and cable:
>    about +2 s   carrier=1, and the network comes up by itself
>
> The device advertises remote wakeup (bmAttributes a0). It suspends and
> resumes normally while the link is up.
>
> WGH, could you check power/control and power/runtime_status of the USB
> device while it is stuck in NO-CARRIER? I suspect ethtool helped in your
> case because it resumed the device.

$ cat /sys/bus/usb/devices/4-1.2/power/control
auto
$ cat /sys/bus/usb/devices/4-1.2/power/runtime_status
suspended
$ ethtool enp6s0f4u1u2c3 > /dev/null 2>&1
## link also goes up
$ cat /sys/bus/usb/devices/4-1.2/power/runtime_status
active

