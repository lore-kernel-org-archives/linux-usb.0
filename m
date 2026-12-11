Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008060;
	b=4JpPi9irlzq5mfjCe78ni6eMfpMosm2/DDULk7hnSmDKLmxEJ6wUPBnx15MthpUBLOfX
	 /ML2wxW+DslEKCaEOYTU0CUn8GG10GO+gslwudtylfVxCLmk3Bo029uydj1HtuOMuWRC0
	 S3X4gFtzTQ/3hSHM/IzPk6vAk87xG+BH98XKFIXodmqb74p+RoUFIkKqcw5RgOt50RYB3
	 9LddKvUhulM1HWCkFX4dO1bY/33GiYCY3Caqp/BYpO0WlQ7eRjKISRz6S6Aim/FoDfTYl
	 A88Dte6vvo/rsns2civTcbohQFo6ymWysS2Ity1XhvV7u3xxXMdxpKkiaLfukfvKRxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008060;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=71sYe/5L2hZ9U4JYwAVJfPN11TZToZn49DqcjFlgJNs=;
	b=Yub7xnea6gFKl5LnC8X9HLH0BtGzd7eoQqHDw98ubuiPc3kxvGMSS7dPykt1dG8ATCb4
	 vZyGRrqCQBSce5ws7ffc9HOM8napl4YYoBjG5MSbRlUXruTS905MnqRU1wfQ0uSJ9kvoj
	 hO9jKWdYE9kTZds7r2JYaAxIxMLNdueGs/swJI6+SSXGKgasf4yhDRxjmaaBLm2gbEW1O
	 c4zf41QLtQf9ou9m0DaWs5JGu5rIddaSPNPgUJc25QfYXYtk9q6/Tw5autHD4GbL3wURF
	 cyKNQzK7z9YBgzhfuY0gQKbj0eZMUGhMBIPZq443rVbLKcS4TkugxVKPUukrVCMpV8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bc80AdjL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB184606A327
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bc80AdjL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FE8B1F01562;
	Fri, 11 Dec 2026 16:54:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008060;
	bh=71sYe/5L2hZ9U4JYwAVJfPN11TZToZn49DqcjFlgJNs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bc80AdjLeGl+dpW7DALMHVjUJpL08PwJQA726N0lrPJa4j3LA2zZa14zKqkdDkw/g
	 /T2je5N8vxeCqQ+odzP5B0lMdLvytojD6m+uhDbf1Ye2puyeXOyEliHdRTulyRPrBo
	 PeoEUv264iqSKvwp5iw7BMRx6lY8kqcZ0ctbDC6YsASozVoq5dWJ+wRt2ubSllvvOQ
	 +SMLK6YtXCwbJdQ3rgPVhAP0oblnyaSZcbzB6eybJiNoKJG40+ka6w38TowUEZRABq
	 xqEoiqkHwWOoF0jL7YlRFbEFHXs3NL2w5fnwkFV4zJEVUbJ33BfCmyY3oH94FEYDK1
	 xLb0KVXQlqcEw==
Message-ID: <sashiko-outbox-264018@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/6] USB: serial: ch341: fix character loss at high
 line speeds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mateusz Sikora" <ms1qaz@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211163351.63686-1-ms1qaz@gmail.com>
References: <20261211163351.63686-1-ms1qaz@gmail.com>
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
Date: Fri, 11 Dec 2026 16:54:19 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1-4 and 6: no issues found.
- Patch 5 ("USB: serial: allow drivers to use more read urbs"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211163351.6368=
6-1-ms1qaz@gmail.com
