Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178815;
	b=0j/dKvh6aHmWxIlbH1feE83MkkYWGXan1w8PGIHxmkCq8v6LUIZFtdXSIjvzma/5yg8d
	 BQSB6AOpj2Ng/9KbrCcFSoz/gp1CfsSaTgizo6YRB4ZA7BUYpn699lZ26r9UW2I/ywoLc
	 YqRumeOHFymbisY0cym6Bum8NE6RU+BL7+/OeEqRU9nvjiJgoKMr3Z+Z+Pk7GR8PPLUg9
	 rfhshT6TMyZSr2u3juftcJF2xTfK3lkDY2aDQ8vQsNgXapwF6AVkkNZkskCLjKk22tZxi
	 PdWH3CJMmnHQ0K1XQenxhDEsZgJJlVofKQg2Od/Fo+0ucWMafkjZput4OiUB5FrSrUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178815;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Kl5uq7cxGGb7zl4CiPBhfGRJBfBDx5xyJVfSoUn8Eq0=;
	b=x7ix1lgY3jWxfSfzX//bN4vImmJFo6XqBUrwRZrtHlpAv8EBnt+FsBqb8TekFidKQhxm
	 tUt5Av/cKA2naTXQLFA0wuSNIXe52PIaP96MLupTrSwk8Jq/nJ37Ipeihli35hYCX8kaf
	 kQmehwtBCEtEK7Z83UsS0T8gJjBSGuZk8GXTia6kpSNR2XYisV6Ple763ljsiknYwZCCm
	 XMdg69M4DGoZrxHtVurUeA7QlZTKrmJaquLqfyoEG5Z6ss77R6E6v+BtMAK5cCCaO37pu
	 Pzz8j7KhNyfoANgIbOTzMDYq5nXh6BfbeTFiB1y+McYOZnJlUUcyHVLt3CBMl84ppaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QkgZ+yOl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BD3606A31D;
	Sun, 13 Dec 2026 16:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QkgZ+yOl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E08611F01562;
	Sun, 13 Dec 2026 16:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178814;
	bh=Kl5uq7cxGGb7zl4CiPBhfGRJBfBDx5xyJVfSoUn8Eq0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QkgZ+yOlZWDLQGqBExZneeULF/BX50UnAtgnNyY6WDn9sTMJnAC0kKcDJ8DPMFP8u
	 bWe9+kGOyldaLrOmBe+ehLQbyFhccytkPjLSxsymllzf0BSbG3ts4gO0DFWNmD37/d
	 AB9YGSaQSSjtj2Fl447PkhofcFBPr4VSdDySY4LjGqdECzyTT4COY0+tLiyz5it7/Y
	 vi5jjV5rq+gMxDJ53zYNi411u3dqPM7PfhAODo56LcGRpSxrBWTI3S0j+pEr7/p23J
	 5TYzapU5TaIxfmN5NkseZdp3ClmGnmFbnmWb43jyX5xIvxGpafOjxirisoRyd7ZEHb
	 gS1tYIUubUTeA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3CE23808236;
	Sun, 13 Dec 2026 16:20:14 +0000 (UTC)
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
Subject: Re: [PATCH net] net: usb: smsc95xx: check for a full RX header in
 each
 loop iteration
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179717881339.1882138.15245651185506041756.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 16:20:13 +0000
References: <20261207-kbug-l1971-v1-1-3881e192f2a2@gmail.com>
In-Reply-To: <20261207-kbug-l1971-v1-1-3881e192f2a2@gmail.com>
To: Zijie Zhao <zzjas98@gmail.com>
Cc: steve.glendinning@shawell.net, UNGLinuxDriver@microchip.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-usb@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon, 07 Dec 2026 16:12:39 -0600 you wrote:
> From: Zijie Zhao <zzjas98@gmail.com>
> 
> A short trailing fragment in the URB buffer makes smsc95xx_rx_fixup()
> read the next status word past the received data. If the length
> decoded from it is zero, no bytes are consumed and the loop spins
> forever in usbnet's softirq receive path.
> 
> [...]

Here is the summary with links:
  - [net] net: usb: smsc95xx: check for a full RX header in each loop iteration
    https://git.kernel.org/netdev/net-next/c/04ac8cff9c8d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


