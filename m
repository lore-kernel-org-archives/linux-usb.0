Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973640;
	b=BUCNYtoNPANW6fmD2mWoO8T3CeTmMl+ST5hpYO5nBldPZepgFk57w8vYoOZntoUqRo2Z
	 DiqRp/IbpwfABR4csSAWT+HpXmb2GkVcJ7n0Vza4vB/TKX6wBZbv62zEveE3wAT3jQUxe
	 1iMU6Jk5y+oNi7EZSpqxgBozArn19vbOvKPj6jzyU79ZPCA3p2T+TqglROSQGG/8izbRX
	 aDaTCIpYELVyErN89DgEivmfodmu1KFan4ZYQSn7SfeLuMQPj6qeeTq3c6tubFVHNkXe4
	 RI7JwzYg0l6ENFA3xpOFNE7rVpFkcoX/BNKGWrT0KBmXWOAVcWVnE7CYDsX+qJzKQvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973640;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0GbHMm7tuk4h7kN4AmNKFdEsC7AVQw1CKM7tjAT+jME=;
	b=vui3XDwjLumIb0pcB06hw+3lpOSCPK0T3fHamo2yDEd/JUuVBkOYOduD1Cb/uVVn12U5
	 R2vfgAWhHdSKCP9QlfDHT0kDwTYvN8jeuM+JtOkRkoB0c0HKC8nntm/M07FtjT9LlbOOP
	 D+fA+CczTpuuT+woUB+I0Mugw3onLes0QwsnGoyF6U48ohPrpAAmnQwGhUTwJCxGY8cWs
	 u6PT63uE1aoaudYLWQUgzNaVsdXYY3FxIYsBIar5zYPRlxwA9hd27Rnx+xALdVaYw6q4a
	 ilXDld6AVM0Zw5AwetTKLq8pzzgGQXVp9MdbDIkeSSX6SeOiLVcOV7smVh5ukNnYxqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kZ/fh6UR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86432606A686
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 07:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZ/fh6UR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50B471F0093B;
	Fri, 11 Dec 2026 07:20:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973640;
	bh=0GbHMm7tuk4h7kN4AmNKFdEsC7AVQw1CKM7tjAT+jME=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kZ/fh6URrKixgO1uPAhPQ9SDOQKniuMCea3cupAdI1MvprA55amKUeTJRLaCodfuv
	 HqaGivuzJrepkP0bzlWs6J5LhU5oSEoFQEvwLIQQ5WZcfCM/vNjU8eljDnxLjGBfz3
	 S7Jxz5gR67enfuOApSz+XPvXd+PbUDSIHCIc1yHEsMS8zpUHedA52erH9smtCRI2am
	 s6zED9UTCKQUxfz+LvgZ9dddq3Iz3vQICYe12TupEcErs+LtCPwVydV76T0Pwu8bfL
	 D0EQIrY9l9G8ULEcwo5DpGVUfdQQenLW/HY/jrYQVxD1VXh5J1RE++7daU9MGCpzhy
	 U+srT55RqqGFg==
Message-ID: <sashiko-outbox-262758@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] usb: dwc2: Fix system suspend on the Siflower
 SF19A2890
Reply-To: sashiko-reviews@lists.linux.dev
To: "Joseph Telaak" <joseph@telaak.dev>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211-dwc2-suspend-irq-v1-0-f1ef86da4a7d@telaak.dev>
References: <20261211-dwc2-suspend-irq-v1-0-f1ef86da4a7d@telaak.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 07:20:39 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-dwc2-suspe=
nd-irq-v1-0-f1ef86da4a7d@telaak.dev
