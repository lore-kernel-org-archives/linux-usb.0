Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797136825;
	b=VAg5yhmYhKICq0lsf1yPxvxd0ECbpIlqaYs/5iSmyd+ITkeQGYPTeryxLW0V4op2MJ3n
	 oBIKQVy1ERT1BqufsTxCmKZ6YegguVBdFNR88yRMWx28Iex50jFAZuZkz4zyi6ADWGPc/
	 5bMsg7p+CYZ6rYPgAtpoBW9yEc5g4Y1gJsIcI/QSkmzoZgv+hluoXdoRhxVfesNST04Rk
	 FfGqOuUy+tIyaqjVoZB4dawKuiQgs3CrZivn95fJ7bJSTapWzEBDvJr3P2hJwvoXurSYs
	 jnrtl2OyZ2Z9oYIR6VnXjiCA7sSW6atTp2vDEm8+uvkponPXWC4MlEt1s39zVKVj+OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136825;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=P8IWQiT/gQA3uMdS33rF091zZmF29Zp8Hrfc4Q6hj/0=;
	b=UD4UAP7CeKcrVo04mVKrgq8n5qIfL3RDr4QWp4zVTcoYrlwdelU1qZ7M01RyS40Um43Q
	 aJE2swgwcP9SwIuBKYT1wP/f/yVicVYEsv5h12Q1v3+yKq2pR4kZw3xs0G6xjmdMX3SXr
	 yKWX1/LQJIBUs4CDor1D8wfM95Xn76QjyWvz7hdgF+nx4AwOCyV0shtfq4CC0vOvYlCrB
	 BCWn2SNPl3T0kFMBRyJcgRIw7TLli7uAzrQPe9DEv/xb1IEhHkKc7vcOGCr1CD8xEoHBd
	 Hcjqn522iPB9vWKJDBz1T/yOjay72sS8meXC/CSvTtC89awCj9CLTvaRyC8y151uYcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZdqhIy1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E7B606A695;
	Sun, 13 Dec 2026 04:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZdqhIy1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F6F81F01569;
	Sun, 13 Dec 2026 04:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797136825;
	bh=P8IWQiT/gQA3uMdS33rF091zZmF29Zp8Hrfc4Q6hj/0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=PZdqhIy1YZOzza/SrYPuNPYo/DiL90J8PyokS/jbFddx4VvdUumYAP0+Xig90pUsN
	 sXh2cRQHaGS5lQkr1rMuy9aQUw++dUXmbfIexkRmLJb/DS23dFfMrwaEOyxgbwbjvt
	 4bGbOx0ri1pk325f+YDAFo+EqFlGC8sBmceF8y8nYlTK+0LdnO6nJHwdqmLNcjsa+n
	 lOcAsIBgSj5CQMpdk6Wgo2Zoigbo4TUd8BvQ/vn5MDBS5QpLwMizm/9eCMfMoa1Mxd
	 0nAwe0jFnhFmqhb2JEMRjYJGq9F9x0QB0s+eFFPt97motfYjJtvvlmZ9cWsiefrv2u
	 KGEQivMojzqZQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB443808236;
	Sun, 13 Dec 2026 04:40:25 +0000 (UTC)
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
Subject: Re: [PATCH] net: usb: replace GPLv2 license headers with
 SPDX-License-Identifier
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179713682364.1630761.9738114319552388361.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 04:40:23 +0000
References: <20261206221614.307652-1-enelsonmoore@gmail.com>
In-Reply-To: <20261206221614.307652-1-enelsonmoore@gmail.com>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: s.shtylyov@auroraos.dev, kuba@kernel.org, peter@korsgaard.com,
 horms@kernel.org, pabeni@redhat.com, andrew@lunn.ch,
 andriy.shevchenko@linux.intel.com, linux-usb@vger.kernel.org,
 netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun,  6 Dec 2026 14:15:58 -0800 you wrote:
> A few files in drivers/net/usb contain GPLv2 boilerplate text in
> their header comments. Replace this text with SPDX-License-Identifier
> comments.
> 
> These changes were largely scripted.
> 
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> 
> [...]

Here is the summary with links:
  - net: usb: replace GPLv2 license headers with SPDX-License-Identifier
    https://git.kernel.org/netdev/net-next/c/54d25dd8dab6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


