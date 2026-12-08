Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722206;
	b=DDF/IK33Lef/KDpKrpK/jzrBUHQ4wQ6Xc7RBfd9a/bdyTyoXAj/2Mr/vNdHX1lToYQy5
	 M33Gi8zuB/MoTv2sAbcLtlZnWZvLKhbwGcnyLYRUcUQXauYoLrOJ+3+eAae8w2rne+5Wu
	 EVmGyvefOKpjjnTUNz4YgqMr1JcRCBIGLs/1VmDClFgZ6uTR4CvYZGqhY/2h5ZiAhT3bn
	 w3JIzvZxg+1l8REV2/K8HG6HXhtdRMPu3evcBWSDodHeoKYqlhF7kEoGP3/bUpf8A8wo/
	 o7TBNc/RwFGGlkG4TXt8RGgi8IStRy6ZXLTdDz7s7+k7C+CsZdIMzzcI0tzucuRwlGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=HayTwooCyiq4v0n6JqjOawuotHHtkavwN3+cCSm12t8=;
	b=nkREn518xRkovJUmzbBMX+kpeMCruD5djHnnzJfDgNghSSs7XKJFXldc264HMyvvGGEt
	 OsSzT7b1rKjzdzW7YoWNn4U3iOCHHA2G1Nz/QTJtxBxXbdp6bHtbU7QeqO0eTgulMkqz4
	 iVW/7ryIXOUucQvC6gW5apsj/DUXYxMAbH2zBXEGiewwTiwb/nUEE0ZV+UBgP5BZ88hQP
	 M8wUTLYfjVCIGg9S5GGxJYOpF7TAwOYDeHmOVuAHT/jjxdK9YRGLMbbcu0FulGW7tN/iJ
	 h/MeyMuwGEyCrqxGrN/dEMgZ5aMy4zNSGA1tljWYHm0zof4UXbT/KzvtPIUygUf1Ldg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkKmO4Uo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A744606A32D;
	Tue,  8 Dec 2026 09:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkKmO4Uo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC9AD1F0092B;
	Tue,  8 Dec 2026 09:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796722205;
	bh=HayTwooCyiq4v0n6JqjOawuotHHtkavwN3+cCSm12t8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jkKmO4UogPleydwr+Rj/qv0bGBx5/I4HB+DiUF1D3ey7ez1q28nzzwk+Uu5YR4OGs
	 eZixOn9kVqaUnk2Tn4Nu3DJ0tbSHRHxxICqOPpfw1VKvfA6gDYCAp4DMIQqwtkZqOh
	 o8xSBJEK3WFcUnyjbaMjPzjW1puNzZ58d3KJgSeTEudQT8fvP20kdymmeXYqsLJKwx
	 hNs7Z48vfvCKYfDMOUILMpdR5AWoq22CphNdsFTTInNFkhSr82xDuKL57Lya15eh/a
	 me08Nn03JRyUprz367wXvjgQUCooao/fewW/7SfqSvW8RLtdG3sgOBiorN1jkyq/q+
	 A0zKeA1xqKWpA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C8C3924FC1;
	Tue,  8 Dec 2026 09:30:05 +0000 (UTC)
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
Subject: Re: [PATCH net v2] r8152: do not (un)register the PM notifier under
 RTNL
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179672220441.595600.5233808668127264174.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 09:30:04 +0000
References: <20261201-r8152-pm-notifier-rtnl-v2-1-38bae73975dc@chromium.org>
In-Reply-To: <20261201-r8152-pm-notifier-rtnl-v2-1-38bae73975dc@chromium.org>
To: Hsin-Te Yuan <yuanhsinte@chromium.org>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hayeswang@realtek.com,
 linux-usb@vger.kernel.org, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue, 01 Dec 2026 14:45:10 +0000 you wrote:
> If an r8152 Ethernet adapter is plugged or unplugged as a device goes to
> sleep, the suspend attempt and every task waiting on RTNL can deadlock,
> leaving the device unable to wake up.
> 
> In commit 5ee3c60c8d3b ("r8152: fix the wake event"),
> register_pm_notifier() and unregister_pm_notifier() were added to
> rtl8152_open() and rtl8152_close(), the .ndo_open and .ndo_stop handlers,
> which run under RTNL and take the PM notifier chain rwsem
> (pm_chain_head.rwsem) for writing. During suspend or hibernation, the PM
> core holds that rwsem for reading while calling wg_pm_notification()
> (registered in wg_device_init()), which takes rtnl_lock() unless
> CONFIG_PM_AUTOSLEEP or CONFIG_PM_USERSPACE_AUTOSLEEP is enabled:
> 
> [...]

Here is the summary with links:
  - [net,v2] r8152: do not (un)register the PM notifier under RTNL
    https://git.kernel.org/netdev/net-next/c/cba94cf03e8e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


