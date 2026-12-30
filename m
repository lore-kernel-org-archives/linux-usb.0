Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598487;
	b=ZTHKp/z991vjhxV/LzRZcXgDkogNcOQyDXJbZ5SyHF6+nSDoO9PHdxzic+9eKfQLsavN
	 jEVQtMnRFTy67Pc0gdaJ6gn+80zK+uteEw7kYu39vt8hqJ5QsNBJdV3l75/aMpWAPpwO1
	 yu43ltd4TFIrcFmFTBLLMaAMLyOKkmorRABzLk6HLe5dxIsiNFovELgZBWme9Z+WgCiSM
	 M58kKWECDf/gvH2QMlC10Ya+7LmQ9ehQgdakeLjwLljlYq2zeeLsFWPrkK5SC7LysDQQw
	 ba0cC+k+U/SkSNpW5FZsGHFfpX2qMqfkrwLy61iKZKIuqEj0lJStsuhd4/vHuCF38/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598487;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=8Cw/wflKgPHwTdiFPEskQUZImPmswF536MUJHeKF0WA=;
	b=caW+jv/kKUGI+ruEbA7WizA3StqueJSZlJ7vvA3wlcJGtFW+2NwQp7UsChOD4vLsRsNf
	 UI4+JK/S9gCc6Fbok6FtOSfbhmTNHdkAOZjL4LgnCTX3rYh8BVgi9eldAbXU6D51M6tIk
	 yAdy039FTPD4mBF7xdQdt3SyeAUaD0zzcz+ePR4zP1kZ/o36PU9peCxrsJ2yft3X70W9A
	 aCQbiXIuyUEhy5W2+aq/Tb+YLRzEBWb9qqSY9hdDuUAJwijy+/d3JcoD8H1bvPTmErTrO
	 1P8tkSHLUfGmJUl/fQZMCo59C7ix80DxnFCUWyGGRbT/m/7USYFBp5xZG59vhsfwNtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntI3Il7M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB893606A686;
	Wed, 30 Dec 2026 02:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntI3Il7M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4585F1F000DD;
	Wed, 30 Dec 2026 02:41:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598487;
	bh=8Cw/wflKgPHwTdiFPEskQUZImPmswF536MUJHeKF0WA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ntI3Il7MuVgsPVc90I6nQtEWQ2gFX4kT0nd/S8fcg5cdQucbAWvYl3ed9fGF15gLf
	 azLv3cZ4qGSWHS8zI25oUUq6NEjOCsTzi56uwzrORrczqJGUxwD15bM7fyOVubCF1l
	 bUzA4DIB+uqo6QJwaO1aClmWrQ3xTNsRgwHv19yVgMqtt3TpRkkE3J4maeIyQ9liO4
	 TmQJkRDXAaVxa5ozkomxsTBzlII6EUFBPbOdlx6qpKtk66nYuBU1WNv3f4xh/of+KL
	 BtIpT1RWhGrw+XXuDCIx860m5P/rTnriMum9uaAoZnYAUk12tgBh6aEtx0dP5AuBTp
	 LSA2/L1G2speQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D676380820F;
	Wed, 30 Dec 2026 02:41:27 +0000 (UTC)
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
Subject: Re: [PATCH net] r8152: use 32 KiB rx buffers for RTL8156 below
 SuperSpeed
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179859848579.3146947.4402646715645169001.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:41:25 +0000
References: <20261221-main-v1-1-bf62a9f34be7@gmail.com>
In-Reply-To: <20261221-main-v1-1-bf62a9f34be7@gmail.com>
To: =?utf-8?q?Krzysztof_Soko=C5=82owski_=3Ckrzysiek=2Esokolowski=40gmail=2Ecom?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org,
	=?utf-8?q?=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hayeswang@realtek.com,
 netdev@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 14:31:02 +0100 you wrote:
> rtl8152_open() allocates RTL8152_MAX_RX receive aggregation buffers of
> rx_buf_sz each. For the RTL8156 and RTL8156B that is 48 KiB, an order-4
> allocation, above PAGE_ALLOC_COSTLY_ORDER. On a small system with
> fragmented memory it fails quickly, open returns -ENOMEM and the link
> never comes up.
> 
> Behind a USB 2.0 host the larger aggregation buffer brings nothing, and
> commit f91a50d8b51b ("r8152: limit the RX buffer size of RTL8153A for
> USB 2.0") already uses a smaller buffer there for the RTL8153A. Use
> 32 KiB for the RTL8156 family below SuperSpeed. That is order 3, which
> the page allocator does not treat as costly, and it still holds a
> full-size jumbo frame (the RTL8156B accepts an MTU of up to 16362).
> 
> [...]

Here is the summary with links:
  - [net] r8152: use 32 KiB rx buffers for RTL8156 below SuperSpeed
    https://git.kernel.org/netdev/net/c/3bf0525a8971

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


