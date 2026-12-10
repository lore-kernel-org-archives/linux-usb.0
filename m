Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861412;
	b=KPVe8B/u1PJjaZ3yhH/ScXPzoLljsSEnsBEPWBIBiMOsPJXDkNPTlk8Jj056B0j4/9Vl
	 MXaRp9kXkQFio8UvfAiYpxD67sFyrV44e1bQtNfARAem8n45RpvKWMuHIwutRGy+DZ/Am
	 GgIP/wpunhMpNU1XDQku8m55PTcCjm7Jv7JM227ZyyOy6K6Eku3olsWT1ahHGXflh233v
	 v9DNF7gtunpZvrg7ek9oeoGBCQWD+fQ5KkuH0Vvgg6nULKTjQIGhmFUDyEfcQ3pX5d4DF
	 VbNeG0/kwEy40o/4SBen0gmjHJ7WaFiWN5Nm2N/1qcTtUwVIeHVrhpPL6T+5aP0Zz4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861412;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Qoj1JWDq7p07qbhJhKmzrNhr2hIISJ5Ftuia/EYwYwU=;
	b=EKjxb/9URFFrsAjJMpYlcgP98sjgdpSeHLiYCHCiwzqS1Ci7rbJbnbBUH7pJ2YPAFvFR
	 yUfRFFz0eTTXgcTQOdjptVHWoKnSduryetuaeCK90zfQoSlvRw0dFWZpcP3aNM9Rw/Kd1
	 GnfPfx6uepAKxt4hco0oGSKCvpf72LRRSnAS8neH1lpOtQcQcPrq8vyKgeUPJxqQB5Z4+
	 Jl7NFXUPgoK7OkDtfI8jfq9ntX45YcMxygAe8XN4bXb3SDv1wQLdSNt08cX/4uH2p+Xs+
	 bFLjY15TV0hBfdjNtezv3wNCRxeml185qNUhIvQocv5KZ9jVViJQNYSfXtq9+i8aBew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLJGxWMM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A7D606A325;
	Thu, 10 Dec 2026 00:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLJGxWMM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6333E1F00936;
	Thu, 10 Dec 2026 00:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796861412;
	bh=Qoj1JWDq7p07qbhJhKmzrNhr2hIISJ5Ftuia/EYwYwU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lLJGxWMM/TbdDEbE64t70Dla/nEHk2LcvZcjZrtNX9+QVhPuKYNwtLHDcYOnm7on/
	 TirzvD1BkhE7+ndV/jiHLTkASrM38sIXDg1ZYAFtW2xUTfhjOkoHaRD1XlEP+wLzJu
	 PSBOUD/7WW8cvTfbLP2Ro4USvnQrVRXhFuXVT+WAGEu7f+ezucW0Yh9tR7ghI0nlT9
	 Nd4BPkWUbuTvoisxEW8r5Rd58npIGQ6FedE2H6Uc26MKyL+p3J33AnfzgS4D2xoj96
	 TaLoLKahPuDIEfS7gyPYYgCgsNtQaIsq3Gznj91eViEV+2nnQXwFtGk2rPBmvYpHDO
	 W5yevhHY+M1tA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59D47380AA52;
	Thu, 10 Dec 2026 00:10:12 +0000 (UTC)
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
Subject: Re: [PATCH net] net: hso: fix use-after-free after failed tty open
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179686141089.2709786.15729330091676493517.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 00:10:10 +0000
References: <20261201101336.164922-1-mail@ynnk.dev>
In-Reply-To: <20261201101336.164922-1-mail@ynnk.dev>
To: =?utf-8?q?Yannick_M=C3=BCller_=3Cmail=40ynnk=2Edev=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, johan@kernel.org,
 linux-usb@vger.kernel.org, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue,  1 Dec 2026 11:13:36 +0100 you wrote:
> hso_serial_open() takes a reference to the serial device only if the
> first open succeeds. The tty core, however, calls the cleanup()
> operation after a failed open as well, and hso_serial_cleanup() drops a
> reference whenever the driver data of the tty is set, which
> hso_serial_open() does before it tries to start the device.
> 
> A first open that fails to start the device therefore drops the
> reference taken at probe. The serial device is freed while its tty
> device and its serial_table[] entry are still registered, and the next
> open or the disconnect uses the freed memory.
> 
> [...]

Here is the summary with links:
  - [net] net: hso: fix use-after-free after failed tty open
    https://git.kernel.org/netdev/net-next/c/cad3772a6816

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


