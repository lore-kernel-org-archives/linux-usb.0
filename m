Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714862;
	b=P1Ilf63zzfSpMToWYypStcS60qUBCeArWilmKsllKz+C39QguJS0i7JiYI2QMmJwrV3H
	 hIfUqL5D3YWZr1+UwfuLl+6278z0m4Za0eQ40Bah2tQ4+EhtaJbVkisp6L4wEQoP3CWwP
	 JmxBs1YPvOXwdLWJrJM2kal3LW9G+cRkyCQBuJkWZ6JxMi5cDysj1wXqXS+C2hs6dwinF
	 9jyovsmuSWGEHzgJatUbdFpAel9cyEnAXyrS1qmzyu71vlyAvTWN+EURaKQ3ELA9D0exI
	 9fvg/5AYh0wHj2FXDQUR0eJptWqsS4b0IfMJHVaxuKPVVxItdFPeyxkFXKwPr2AByvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714862;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=bm9hiAi81biTshxCgh//qz1DYjBSDdc3VAA30Jr0W6k2ZS+1cOFu+bxSOa3/6dADHHMw
	 Uk7Dz0M6yc8BaPzIzKUf2MUnZc68CBrisiCWAofO9lZS/+GI7ufPYNwoZr/46ZfflQnR2
	 NrStEDyVPMmDgZRTLeCZ6qYeqqoSbFTsts/826LheED8DucUaVYWAduPplq06tdWvLuPw
	 0SKYU/XJQ7xiXuDah0mDddOF00pSLVKGX46rPviD0MGufoGBuSCR7R6usw2D/kRhZh9W+
	 W0EiA/4xckIoGT42YYUGymD1y0b1llFCDrpP5+1ST3dwT9UP4QlYj8Uc6CEnapytWew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IH9fZRKD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95EF6606A333;
	Tue,  8 Dec 2026 07:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IH9fZRKD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 995501F0092B;
	Tue,  8 Dec 2026 07:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796714862;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IH9fZRKDfh25w9f2yMEEYphsv8bOT+t8w392xFIRpGY19r6WvdRvkXZyt0ITS9ImD
	 COIIXSBP2BqAXW1wH8uSkaxyGbVXB507ORvl5UmpNY8vBwm1QwUYfDjDvUa+71tKfQ
	 7ttt/sYPdi8KuNEVeGjG5jXhOydBaXakKhsAE1p9oP/oyZA2UCZt2mybTm1cPhoBBu
	 mSon8XE08ZQhoipiJTSyocpPN6KAil16ipjmrPQJTDXgM18vwrcSyGOAbkw4jqj5DH
	 7NwPV7vjg/DL0Jicu2mMutiQf73g9d8i0X/s3sAdSiFOAJXmZHtUhbiZvJ3sXN5Piv
	 eda2ENexe0gzA==
From: netdev-bot+sinfo@kernel.org
To: Chih Kai Hsu <hsu.chih.kai@realtek.com>
Cc: davem@davemloft.net, kuba@kernel.org, netdev@vger.kernel.org,
 nic_swsd@realtek.com, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
 edumazet@google.com, bjorn@mork.no, pabeni@redhat.com, andrew+netdev@lunn.ch,
 mail@birger-koblitz.de
Subject: Re: [PATCH net-next v11 00/12] r8152: refactor and extend
 RTL8157/8159 support
Date: Tue, 08 Dec 2026 07:27:41 +0000
Message-ID: <179671486117.3307.13744206079234110723@kernel.org>
In-Reply-To: <20261208072343.2411-1-nic_swsd@realtek.com>
References: <20261208072343.2411-1-nic_swsd@realtek.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
