Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797610622;
	b=aPjGIOf0LfdQwHon/O/xRrYo4TJKdyxuTsslHAu+p/7DT9EsRyX93dcalGBB6ikl8PLs
	 aauQA81UnHdhEECnA8Sp6KElWBe02clIow/dlH9OgOVGqYUILrtZCQEk4S2bpoUax1RYS
	 bGwU7KHbitNUBsRkUhYkU9U1cUXJ8edEgMfkQvjLHNR0i6KiZ4zOk2m3KmcbDQGpf2s9j
	 z2jziLvaAw+sW0DyMzp2d97z06mTFvPD3ZN7YZiuUaiObcvhbvafqDVb/qd72kKCbHupi
	 mHOBfA3nf5C4kPMCEfUqcTtQbCClLfMUUaygCXZJEADVFrb0PH5okz6rfD3jTu3LNqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610622;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=BqK7wD98ihWwaMeHxiEwoFRVWhcFwpKSNlmCE273+k4uAWNUm7cU8nKC80dH90REXpAN
	 r8ilsZtsNwmfFpm9EdkiFBzGNpMxhkznYNDn3fBE9km64s31h4R2e+CiF3R2s1YNYXJpd
	 62f2652BF3pos+b1zC2LokNa0NwhniZS1Im5ADznKl3Qb1/F80Rv6QV4c8U85JHon6rxm
	 tnaI5D33cBnzGVUc8QX340Z3I0xNHOvuHLQFb8s5TsXdqFwKIPu/Yw1PnGBD57TGTmCjp
	 Q7uYpPcXyIetKIufx8bVNbAtyp+YRJvMhJkkhx3wQ2gwzkWndslXrGQTQxu0jhiNg2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVyxGrOp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBDF606A32D;
	Fri, 18 Dec 2026 16:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVyxGrOp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A900B1F000DB;
	Fri, 18 Dec 2026 16:17:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797610622;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gVyxGrOp+YGzENu5Mq8lMi9ZBZok40d5UMc+FMZxtuBtlJl8qJ9dqHo5MTMUgh7c+
	 ErAImPVxaiWCZ1ebNhhAU35ssQ/a8SqCeMhU9VE+JEEP2P+RCDNGp7ysbZal/HKj/4
	 DBpKmXXsqH/CjUCQKXgNLj41tXC3m5o5W5u8ooreCglw7CI4zBwKDPe+jNzJH5kLpx
	 PopTcwtKvqrrm12ycWYSGEBv/FqdvlXsZ03Yya7kFwUQ46OoDLEKPgI6mbvoIDoDtV
	 iuF92Tryg5CzE9CXwzyEn0ig/1lnmsCvqx2nHJ2DYstRGoFQvkpljy1e1cpsYatZmk
	 kLveTvCB5Va8A==
From: netdev-bot+sinfo@kernel.org
To: Chih Kai Hsu <hsu.chih.kai@realtek.com>
Cc: davem@davemloft.net, kuba@kernel.org, netdev@vger.kernel.org,
 nic_swsd@realtek.com, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
 edumazet@google.com, bjorn@mork.no, pabeni@redhat.com, andrew+netdev@lunn.ch,
 mail@birger-koblitz.de
Subject: Re: [PATCH net-next v12 00/12] r8152: refactor and extend
 RTL8157/8159 support
Date: Fri, 18 Dec 2026 16:17:01 +0000
Message-ID: <179761062122.382569.13393171232166468220@kernel.org>
In-Reply-To: <20261218053749.45769-1-nic_swsd@realtek.com>
References: <20261218053749.45769-1-nic_swsd@realtek.com>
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
