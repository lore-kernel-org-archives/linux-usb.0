Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795946941;
	b=aSoGEQ/Sl/vmdIcuLZOTWfhWhMDpsu2kKgWL+IT849vIJoO7vXXWebOFy+7TOQfhUmvN
	 6/n0IOzCVuUa5szmegmoQzG+O8ybHxRGbrwpuWI3PU39QOIi1DP0V76XFU1bZJrgkyNt7
	 0DVal+u6A9ybhTyb1o3R6Z6pX3wh3BXQbBjjKhBB1c4tuXfY7RzTnzkXAofFsiIxdiyYJ
	 NU0yfAV9EnrsX0V0Il1Z1NkT8O84SYumVJRfZiJhhbeKyBNm3wwF18KrDIfqz58UE0skF
	 MSt9S7s2Ub32dWKJaTr23xZIL5wF9fkAW4C7xq492TyrXAbtZYHWg5qx8YEw69ZJrkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946941;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=1vXkF3Ivi4o1Z+VC2DE78pw0tBluazC56ugPtvqHdkI=;
	b=xA0AQJAOk7F7LWwvtV5pTk7gAkfVg1sYSW1jZx0O/bwHOiURPx1rKomtLdMg160AGAEV
	 nRo1YWOGTqhctv6ZJjZc9x5qna5KhDlXJZ0hroFwfK9XPxhbCTjaIVR9eXJ6/SFgJQLR/
	 mW1WNguImpenE1aDfzcDsSw5UpjtlFKta9AEk6gswYaOi+TTtF5bcgFPaTQjK0B6zo7Gf
	 J/4dyFJvwpbvnhI72cM+d1PE+jgg7Au6s1Q7AWUvV8OWZ14QQKvrJDR6eGtXbZjQb08mH
	 Dcw8DJEhu2HQq+FLr3fzl8UkGJjgPq/xbfTkdG3mNl6/gafITb4hWniJjjppBmJC4Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kw/+qL3f";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A65A7606A323
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 10:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kw/+qL3f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C98C1F00896;
	Sun, 29 Nov 2026 10:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795946941;
	bh=1vXkF3Ivi4o1Z+VC2DE78pw0tBluazC56ugPtvqHdkI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kw/+qL3f5jcNjljCHIyiyuoaw1KewkBMh7DqGxDD6o738o4BEJwDdRL5Zpq4i/7CQ
	 1uU+1BN8tVDhjWbSBvb6si1q1/XJkjNvy+1DX/btqv3ukIXme4KrCXvUO9gsuQUq6n
	 SkHmKbCzrgJIhjNRkNpbkKqTss+dXHtumzLYZF6cJIAv/PGyGT8UDwSED/zQ2SQVTz
	 miLV00pMtwd7EuGNsghXg+pcsiiL3fvIGLqdIV9Q7In9ifLDwBq5hgJCRRjLSCJim/
	 TxjCI9eeUr/BuQW9QiELWOZ5zU6wCPn5tMXSL+majRtMNglzkmLCbaMLJ54bd1h3p3
	 0Ml08Q27SZsfw==
Message-ID: <sashiko-outbox-239486@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] Remove obsolete AIRcable USB serial driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manuel Naranjo" <naranjo.manuel@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
References: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 10:09:00 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129100353.3055=
950-1-naranjo.manuel@gmail.com
