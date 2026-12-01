Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120335;
	b=HaDBiYGa85bKBIxWodCBGhjPOUO+/QnMpayAif8gX3VhQvqj0GjMoGCZVpnSy1DhicrA
	 5UW4voxrBWoqjoX6ydRN84R3iUeWPS4G9A3RJHufowiYgnOtesqRksD9zLf8intBojWfY
	 V5Nqkwm2VPnkQj9r9aqCU7X8TUHY6k7Et8nULqJsT3lY53lhX6LTDd10Q3CVGZ3EaxQRG
	 fkGcVIg2x7t3Yx4pJdgn06knvHf1QN7tY30JFpJfRT2lZcm9B7G8hoRq+zCZpfOAC/3ub
	 15wVF1KitMYZnZIPUC3opiVOn1fspmT8aMM37QR5Zd1Scs/1jGx+BkHifZjvp6QXv1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120335;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=XlS1iS3xUk5ppXVXebpeVFunXemGPI5HL6Hk6ZC3q9u04xquB4vulN1hHF5g2X6Uf1iw
	 ihvm2nMXOXfEaGBVExCJRNrCOVfZbTjHLFIDd/El/FeFyynroYMzm7twkd37Pf9exPq8t
	 tfCpZuiwCUOjJLh6eaynKWhxgWoGWQlkcSpPJgQit927d5tj4xB0gx/AXH4TKR6xmHb2H
	 yEFWQn/Y5P7wHLPwOpogNeyfaRXWmtwzvM+6joWAg5+iWtwg4K2C0mlRvllAZWKWRBNcn
	 DibbpCqB8SMNKFRaXYPfUeU0oMB32BsRdzP+/0NeChlKcuw1qM65uBe/VyfvzeEpPQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAhLtHUi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8DE8606A31A;
	Tue,  1 Dec 2026 10:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAhLtHUi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7F2C1F00897;
	Tue,  1 Dec 2026 10:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120335;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lAhLtHUis7HGUUPfEWaGPRcPsq3/fDMOL1dGXuFdBDGrX4y0z4GJL2Mb97Qy+anDl
	 fKDugtLZcGmm5CyfBfnORYud6JBh5f3ppD7CHK6zonI4RD9bC8PqVbFwR8JjBCx1lc
	 15MGWH8XbM9fJVWEUXKzONcCLTc3yHC1TTeAuCsdDtyZt1bGNfYGK1jIzcRccUAyWW
	 7VPt2FN2esnJ4Ug88hWgeJnQ4hw5zcYRDdi8/Mg53cGViolYr4s26C3Ln75dkZqExS
	 ubxbq6lfvg1FKxENhwNb2ftrb0SJFoIZq+dJBmdcYmntpo9j2lRGi2YK8MIeRzNNRY
	 Tty5LceLGzXhg==
From: netdev-bot+sinfo@kernel.org
To: Yannick =?utf-8?q?M=C3=BCller?= <mail@ynnk.dev>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Johan Hovold <johan@kernel.org>, linux-usb@vger.kernel.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net] net: hso: fix use-after-free after failed tty open
Date: Tue, 01 Dec 2026 10:18:54 +0000
Message-ID: <179612033434.3305.13685457274572639061@kernel.org>
In-Reply-To: <20261201101336.164922-1-mail@ynnk.dev>
References: <20261201101336.164922-1-mail@ynnk.dev>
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

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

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
