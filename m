Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500607;
	b=adMyGN7n/GtmZwJwX/JHH9LdkTZFr8+paNeD3B+Rg4iVRxKN1qLOVMwyair5oiqjIes5
	 KM+XDJZ73OlExQ4ful0iWRPkne6kVhGRRmbK/PPdcNEm3Lh/1S0lw/baXbeXtnnI1gOi3
	 WQ5ql/bCzbWGWN7wj8o0B2gFNVuIqdcj5G7fWr+lcTVkeSf2emnPQUTDv+CBHf4PkHjrq
	 G4Rb6fgaLj5rNY84QsQRnXDfJPIc12Ers2t6iENjeq/n8DHnQkFzlYFJ7ONGtVAKXRd9V
	 Q6EDdpYwy9xym4O2rtMiK20zjMo2MDqLq5QDQI2fqeXv1HuaTsL0W4zIP0t7Ef9uf4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=j9y9M8fEP2o+xh1sY20yN+8GiJEqYuDKUvcTfdXT0m0=;
	b=NKf6dfn1/oQTlZhT/kHCrrOEmR9qTR7aBFy2QEy00uziWJPtqIb+ZoCtz8nyGvs04zDh
	 frRYNIdqhKuRIFD7tuq1Bv4jYDGB4Yrqja6wi8mn9ks1roUFFfNrx83YDn5SuYJ/sJ8M/
	 pO5zlpaAeDU4Ze+HxWdMAV7XUmh7pMUyozI6uue8gqggBYoBj+MNMMb68vuzMQa3ymcbQ
	 Ff5OH0MUrsVWVF/hVQmK2V9FJ8TtD+FcePA5e7qFHAW1bISGJI45N6fSspmJIdg+LrITn
	 GLm8Jbf8x0fZZ7dZuLd+rIqKV3Fz0G6ToNJ5BgaLJlJ0pkcBjz7nfBMmV0jGnZRdR1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHkJ8WLX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E83B8606A330;
	Mon, 28 Dec 2026 23:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHkJ8WLX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 855211F000DA;
	Mon, 28 Dec 2026 23:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798500606;
	bh=j9y9M8fEP2o+xh1sY20yN+8GiJEqYuDKUvcTfdXT0m0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=fHkJ8WLXVdofloHCE3mYECLjsrgMAeJzOeQHdjBFFelqp2l8otzzTreAL1Lo7emaf
	 H8x406uhyc0q/f0+NuSPLmoTdfjF0ZIbjf0EvVSD4lS+I+xdIHfG298CsIaDpLW8l2
	 jnGaRfsVtIzE0qKMAnx1v3FhNtHP/tA88XalMjWn9N/tPSRKlYQiQlXeWGQP1hovWd
	 JbJpvXZm2MRMckWZOr9/sZC85UbUen9zb8BKX9oFmO59cRUhIPlPZFRxtj71lqDD98
	 7fjFVgH1ip5m4f+izkABoY9WYZL9qQVk3JpEV5mY39GDcc0wqBbcr7kSoxS0aTvw2S
	 L+r0jzu7TxdBQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79DC3393106A;
	Mon, 28 Dec 2026 23:30:06 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: usb: cdc_ncm: ensure low-mem NTB size forces
 a
 short packet
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179850060531.2062503.29536002755774573.git-patchwork-notify@kernel.org>
Date: Mon, 28 Dec 2026 23:30:05 +0000
References: <20261219232005.94467-1-william@wkennington.com>
In-Reply-To: <20261219232005.94467-1-william@wkennington.com>
To: William A. Kennington III <william@wkennington.com>
Cc: oliver@neukum.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, bjorn@mork.no,
 linux-usb@vger.kernel.org, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 19 Dec 2026 23:20:05 +0000 you wrote:
> cdc_ncm_update_rxtx_max() increments ctx->tx_max by one byte whenever it is
> smaller than dwNtbOutMaxSize and divisible by the bulk OUT maxpacket size,
> so cdc_ncm_fill_tx_frame() always has room to append a trailing zero byte
> and end shorter NTBs with a short USB packet.
> 
> The low-memory fallback in cdc_ncm_fill_tx_frame() skips that adjustment
> and sets ctx->tx_curr_size directly to USB_CDC_NCM_NTB_MIN_OUT_SIZE (2048
> bytes), or skb->len when larger. When a fallback NTB fills to an exact
> multiple of dev->maxpacket equal to ctx->tx_curr_size (for example 2048
> bytes on a high-speed link with a 16384-byte dwNtbOutMaxSize),
> skb_out->len < ctx->tx_curr_size is false and no pad byte is appended.
> Because cdc_ncm_info sets FLAG_MULTI_PACKET without FLAG_SEND_ZLP,
> usbnet_start_xmit() neither appends a pad byte nor sets URB_ZERO_PACKET.
> 
> [...]

Here is the summary with links:
  - [net,v2] net: usb: cdc_ncm: ensure low-mem NTB size forces a short packet
    https://git.kernel.org/netdev/net/c/9cf9e56a1ec6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


