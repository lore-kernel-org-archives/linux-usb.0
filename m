Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087948;
	b=1Zx6otj5RKnB6AYaQOnJ0a11sdGk4NSp6Hco6hzqQIqvov9GYVeNb0CVD6Kyck2nGtQh
	 kMvy36/wJVZOD4SebH5CYgdh8f/2RQF+G7xB1cw9GTuQ7uKQojtnZxlYkXjVWIj8m/NKs
	 82XkHk1edQjt1+AqDnIETVcThSb+CB3ZYbBpeIjyPsIOp+MTx7t6/DVRDgGj23N6A9vEG
	 Hs/f9DfrcblBuzzcozqjfEtvNr8yp5O/Ghlu2D1JmN36dQLyTCD2QNRRC5ocqknDqpwma
	 q76kJHC7WqayS1sVEDDyayleZ7WsQECSvhQIcVlIjDICraYdjzdrX78DTE0G23rR0Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087948;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qxyLroXOSsXkOVqL4iap0XpJgWrlXHTXlpw1KvrcWMU=;
	b=m8XYXvp/qtsztDV0UUYOBdqQI3V+FmlJEbBpEsSH+tHfnYXBPOr0MLejbQ/cK4Qfy7PS
	 KXEPlgT9nrDdFDKBNV5Nlfm20FmTuDMPmZQuzy958yPQDHGt2qux1LDNkbBXa7er7p5nF
	 BoN7hM9wbZft5iJeVqWwoHVp3u6EFYirubp9ZzaSzzG8euJDpzr8UeHGoREpdNIGg1Hkv
	 BwvsJaplo0PN4uC+50SAI9qkSnYJ8CqkXrGdbxpr0odT56n22KjCWzt7S7e3XmSxdiZfG
	 HzOjln00FNYbTVTchAYLTr8wAz5Hafn+nTEURbI3kUlHrurJsl3bzuFU2AJWXhddDLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lY+XBSPF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99599606A680
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 15:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lY+XBSPF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62D4E1F00936;
	Sat, 12 Dec 2026 15:05:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797087948;
	bh=qxyLroXOSsXkOVqL4iap0XpJgWrlXHTXlpw1KvrcWMU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lY+XBSPFFrqhrXYdMu5t3YFkFC1pjccuMeNoB2FVHWxLn/6J0KW+LLAUu9SsOrG3Y
	 lOG/euzNxSE9cRdiKT3zft95GGNMaHU4ST+yy8BDhYZUuxkiqPcZKAJt6qDi58F2Hl
	 +avUSqS0JQHPgmIqMQjBnUs1bnmHwhzZkMepGb6JtmRe0c5n7o8ySSppVekPGIEsTL
	 8axJMU3WjUZUi4YoIKI3fa2l9cJH6GwerdncAJuMzCQxbW9A7yyle9r4oLKur3XQbm
	 jpR3JcmOfHD3n+1FG6XHVWwxlrjS6Lg9q+uJt4NnAsmOEgAmKrZbSlqLJtI10/GRge
	 xM2DFLVdpHhwA==
Message-ID: <sashiko-outbox-265699@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 0/6] usb: gadget: gadgetfs: fix ep0 request lifetime
 and control races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jing Lin" <kayano050408@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
References: <20261212-gadgetfs-ep0-v11-0-a3b194680dd5@gmail.com>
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
Date: Sat, 12 Dec 2026 15:05:48 +0000

Sashiko has finished reviewing this 6-patch series:

- Patch 5: no issues found.
- Patch 1 ("usb: gadget: gadgetfs: fix ep0 request lifetime on u..."): 5
  potential issues (2 High, 2 Medium, 1 Low)
- Patch 2 ("usb: gadget: gadgetfs: isolate ep0_write() buffer an..."): 2
  potential issues (1 High, 1 Medium)
- Patch 3 ("usb: gadget: gadgetfs: fix ep0 setup_abort tracking..."): 1
  potential issue (1 High)
- Patch 4 ("usb: gadget: gadgetfs: NAK new setups until control-..."): 6
  potential issues (1 High, 5 Medium)
- Patch 6 ("usb: gadget: gadgetfs: avoid writing through the con..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1-4 and
6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-gadgetfs-e=
p0-v11-0-a3b194680dd5@gmail.com
