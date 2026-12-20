Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777622;
	b=oNUGJCKf3he2dSOYQGMf/hmdykK8So0ggXVNs7nD6sMHiqrxZD/LkwO2rMYRf/FzMpdx
	 W/Hcbw1Oa9shAUdAxa/UU46bGeC4T3Uy4UIvN8NAAZ261oOoUA8rjhJKJbY/y65AWv/lB
	 JESzm4RgKdHAskx+7XE68U22SxaRJ5LRiYhtWifuY5i8OsUUGfCAngzKD07olBm7NkDdR
	 1DV9THFJwy/QTGUhZVdi3lehrd1In7rEs3sJP4Xu+kLYo9uB57jGOSQCQTVnMDOU61Dux
	 UH9bPxhiT5Hod3zGbPy8GRMYrBhvrYRUnugZb7ANVR4ptlikQQJkYTayJnFkywlA5vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777622;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5rwZBfCjqAadyngDsE83JEn14Y4hGPnmVix4d3f6Inw=;
	b=bCBBPuakQnms81S9tkSC9vVUcQscN+CFjF8EpEFvClIwNhEsDJZI7jiAmZ2UHuV0yVij
	 vD3d0J+Ro4+bX1zlMqddG6EgMX1hPjLoWZ2jgJOeog8oxEcm0sK9t2P1WwMnYcLAE0LJe
	 PKzHP+zgd4sMH7TU1AuMbTzoevwxQ4TOhgI5kHQjFolEkw2JgVC1UT738JrQywGqGpM/j
	 RzwLTw9JVtZT+B1ajYFvvqBCO6bBdqUxVntPKcRvmZpvkSzGMOJAe0jJx+D5FmpwfCr9+
	 eiP8nqMdCBQWYcsFth50c+Qw8rOo3GBkw7u7qv3H7Nea8kqF+7EBr5foEuhD9J9rDmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSIyz2uG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF78606A32F;
	Sun, 20 Dec 2026 14:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LSIyz2uG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F10E1F000D9;
	Sun, 20 Dec 2026 14:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797777622;
	bh=5rwZBfCjqAadyngDsE83JEn14Y4hGPnmVix4d3f6Inw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LSIyz2uGm+G1BhXPE4l37pyTBWBdZlG+njnMnvXLj83Jqt1JSMxa3bP6r+rubCpWg
	 4/UavXB6pGfA1OkAmUhppS2RBD4G/tM2/iPVhKXV10yggQk2MYz9/wjgOcLV6Wqfc6
	 vO/czZml2edp1KRvbghisg5S4F4mcRlbFy9r60l+phgTtEhST3dV5aik8DmUTb4qHH
	 uU0hgBHFeF6HuOtmrvkld1XPAZLWjchvHU58MhKoWFWhEiFre9YRGww4KYfTiBU7mq
	 OBWZKfr/UWSHHjSP2lmdpQ76Tcn6WHWnt+F1PNuDzoMePEM5us6rkVw8fdXIRMUmhN
	 PzoBKaneVQI0Q==
Date: Sun, 20 Dec 2026 06:40:21 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: weidongw@illinois.edu, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, pabeni@redhat.com, hayeswang@realtek.com,
 linux-usb@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] r8152: Initialize the tally counters in
 rtl8152_get_ethtool_stats()
Message-ID: <20261220064021.0a9ba0e4@kernel.org>
In-Reply-To: <179753226728.3147.7331571903850847054@kernel.org>
References: <20261214-kbug-l2877-v1-1-8c9b8371f041@illinois.edu>
	<179753226728.3147.7331571903850847054@kernel.org>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 18:31:07 +0000 netdev-bot+sashiko@kernel.org wrote:
> - [High] The patch fixes only one caller of a bug that lives in a shared
>   helper.

AI suggestion sounds reasonable, please explore. 
