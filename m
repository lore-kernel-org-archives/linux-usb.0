Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598483;
	b=F9kmUgoMupgSvO1tkTPfJpwg8qnXD6NWjEdLsPIFY0J1aGtpaB4O4F6vFWqQZL1KscyK
	 ZQODRoXQQ93/nHmtX3pIp0s/wTO129pAwr3XyKl+ZDp/4/3sVNDOvDYBB1Tj4mgxWWhYF
	 ropalRsXaTGsuwvzgnuKdzKHSYOgxqvdr6iJw2+iTLRxgQ+Yxr+ll8BcOstHNsF6ANtA9
	 A7XzF5g13QzlbT2G04d951kGAhcL2SyRMAhnBVxJAihqlG3hnXSH4mitBwtKI4jUZlKTx
	 LzIFUvLceoInjHyuGcySsGKk8n2sos8PlqHC7IwQyLqvw+J8MxAop+eXLblSVY9Z3/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598483;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=RmdwJThDQWPPdKCPaM87w6DTfw3IvDsEyBHZ3n3wAtI=;
	b=ZLjViIyIH3hqzdYMEQWXSrQVx+xpjfgGIG/tg7sgQZQOpUsvHTdiUM2taEx8ujppI/zr
	 cIRk5ctwZCepF4R/DwwdMwhgBYeXbcMNbzke6sYfgzvxCbnbDK2NBwZs73w3s9+rYyZJy
	 89QOqo61849kY1NDtPxdPOk13WpZIDRyl6V+4KynzBV/GKbB8bbQSVBl1+9S2cT3oHRf6
	 ppk5C2Dq737limr0lXN+GX6StTV8xsgCadDaWBHZ5WQhKNilyqQa29668wANIU9Zu3qNA
	 jOHTDR76qaBIIAlIach1BvN1kxAOqWVrEk8PinMLyYbmsloJHGkkVEzsa1NxRaPQimQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4mZEk5E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD66606A68F;
	Wed, 30 Dec 2026 02:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4mZEk5E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6ADC1F000E8;
	Wed, 30 Dec 2026 02:41:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598482;
	bh=RmdwJThDQWPPdKCPaM87w6DTfw3IvDsEyBHZ3n3wAtI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=G4mZEk5EcCvnTSPoonHS/82po6tI73GWL/fTZ6j/Bgt+AIp4IPjo6S6m4hc5GQcIS
	 KOJFde47RsuCYTIC0MFw+O3LKAj7IYkbKJzkJF9lkJQBC6iirhGWbE8I6BygHGM1Xn
	 f3mHEO6omAxO6gAQCOaduaaljbGfD35WAddC10DSZkrO5VMsiVk9AQE9WGDuyjetNi
	 Jcq9Qn99ckm0Tmq3v2DS503OjsVwJ4BLCEn8/Z/phBmHdyG8ius0ueYFzp8M9woZJ4
	 90e4xbUIWQIaiSBQv87wpVet4WNYX/rAhsnPeO4KidB4acsnmWgPg6NKvnvtqLTgQ/
	 ZxR8ugwARPPyA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6C88380820F;
	Wed, 30 Dec 2026 02:41:22 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: usbnet: don't reattach a netdev that is not open
 on
 suspend
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179859848129.3146947.10814788419482250860.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:41:21 +0000
References: <20261222032303.1466957-1-manbing3@gmail.com>
In-Reply-To: <20261222032303.1466957-1-manbing3@gmail.com>
To: Eren Chou <manbing3@gmail.com>
Cc: oneukum@suse.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, jeff@garzik.org,
 netdev@vger.kernel.org, linux-usb@vger.kernel.org,
 syzbot+c9ecf60a8adb7629821e@syzkaller.appspotmail.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 22 Dec 2026 11:23:03 +0800 you wrote:
> syzbot reports a WARNING in dev_shutdown() because the TX watchdog
> timer is still pending when a usbnet netdev (net1080 in the report) is
> unregistered after the USB device is disconnected.
> 
> usbnet_suspend() detaches the netdev, stops the URBs and then reattaches
> it so that runtime PM can later wake the device on transmit.
> netif_device_attach() arms the TX watchdog whenever netif_running() is
> true.
> 
> [...]

Here is the summary with links:
  - [net] net: usbnet: don't reattach a netdev that is not open on suspend
    https://git.kernel.org/netdev/net/c/393c7fd85a41

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


