Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272812;
	b=GAEp8osAAPmTOb/IvZ4PpYkYlkTiUj42iFgr7Lxke8n5t74OJr0RlyoRhC/yXiecVLyK
	 doQ+5bN5AmIzNs+DX/ZKNmiG7U+WqtssByAiuno3pgP/Wl3r/he9LNbU6rlDqOtHv9VyB
	 21X+00pRu+T3uGTJS7MxRqwZ9ZZRWyXzI95846W5TV+iWRHZ8fRug0Bi7xbCSXCl01xRL
	 jQ/YnL+JPuX7sFt0lc+VQ1gXIHXsilPZ3BkMw49Wo5ayfmV/jT505ksmsSW/rzkNEIXl4
	 kpnMMPbR/b2v93YKcluf4AVXItwzdzJX+KDGbqNwpafLaLkUYRpXEBI6Wm6ShIu71mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272812;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=fTilOXWnu/Uog9ywsJ6xmlmutaa9/Co5VXU0xEgr9sA=;
	b=FTgiI8KF34nRxyMKPTOdFe5FSNt1/PByf607DQjsMmWTCfigEOxmL1srvNAvQdGm5WCg
	 mL49JMkX5upIiIkkXF8ihPDkPWhDgmGqYG2xKi59aNDauTbkfy+CLCZ+N1bOY7hrqQTOw
	 D7kID5DpKaCz2WJM4QH9yQUfwYrYvoVIgSK7dvqqa0ml85KEELrWOPAIymFb/DhwdAVoU
	 5gUMHVVqbWn64wV8RPFxRsSOoz/krWggjmlQq8gV5a7GQMwHoI4vDbPKZRQAlXUWru1SI
	 Ri3b7fmTswaxhdHbv8igPP/F/dJ+FwqJhcxgVQCDSru0SQrWEmZNoY49mmk0w4Ju5GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jPWeIHTq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B277B606A322;
	Thu,  3 Dec 2026 04:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jPWeIHTq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E33E1F00896;
	Thu,  3 Dec 2026 04:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796272812;
	bh=fTilOXWnu/Uog9ywsJ6xmlmutaa9/Co5VXU0xEgr9sA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jPWeIHTqLjOFAZt1NvSb+M39TsZuaBWMs6fDgQBv/Axb3bW9kVF3zTJfUow1EYj3C
	 eopAg56KJbprfaKpXAo0hRJgHdhJMayGKE+qVIcQaBFjl/J++6Zx4GiU/I+WBNw9iw
	 AIte45Z1wVm5DSy6XPlownBN0hxdELImiMw4Y/Hjo9ZTAtycXykwQhrQTyqRxkhpNd
	 N1d0wZXoZkrtEvPG/4vVJTAJfF7qgzqy/mzgODntNOkAxcNVYvHK4mR0AtvAehbLBq
	 XPdSHipsSXp8kctjYDg/oLHleFB1M+RGkJe3279PqHe+qoEzF/WtjuhnOOilmzhZbX
	 qM2NRg4KP91vw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 348513808236;
	Thu,  3 Dec 2026 04:40:12 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3] net: usb: aqc111: Fix rx/tx_fixup issues
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179627281074.2359732.11182503244536656534.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 04:40:10 +0000
References: <20261124-aqc111-v3-1-10f2c124d808@birger-koblitz.de>
In-Reply-To: <20261124-aqc111-v3-1-10f2c124d808@birger-koblitz.de>
To: Birger Koblitz <mail@birger-koblitz.de>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, edumazet@kernel.org, linux-usb@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 18:14:07 +0100 you wrote:
> The MAC supported by the aqc111 driver is very similar
> to the AX88179A. During the development of the driver for
> the AX88179A, the following issues in endianness, respectively
> alignment-handling were found, which are also present in the aqc111 driver:
>  CHECK   drivers/net/usb/aqc111.c
> drivers/net/usb/aqc111.c:1094:34: warning: incorrect type in argument 1 (different base types)
> drivers/net/usb/aqc111.c:1094:34:    expected restricted __le64 const [usertype] *p
> drivers/net/usb/aqc111.c:1094:34:    got unsigned long long [usertype] *
> drivers/net/usb/aqc111.c:1122:45: warning: incorrect type in argument 1 (different base types)
> drivers/net/usb/aqc111.c:1122:45:    expected restricted __le64 const [usertype] *p
> drivers/net/usb/aqc111.c:1122:45:    got unsigned long long [usertype] *[assigned] pkt_desc_ptr
> drivers/net/usb/aqc111.c:1235:22: warning: incorrect type in assignment (different base types)
> drivers/net/usb/aqc111.c:1235:22:    expected unsigned long long [usertype]
> drivers/net/usb/aqc111.c:1235:22:    got restricted __le64 [usertype]
> 
> [...]

Here is the summary with links:
  - [net-next,v3] net: usb: aqc111: Fix rx/tx_fixup issues
    https://git.kernel.org/netdev/net-next/c/c764ad541424

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


