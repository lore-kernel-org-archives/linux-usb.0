Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534662;
	b=uWzZ7tGuJ3bGu7K7ALDVjzlSMpBbhZ5p6ms2XogUxDruHUHeFAdGYYf5OujOg8WSpoV7
	 u2VDzu/6AAqqtt43dV4+XVKpUQvbzXAGo1BRAFz6gRXmnSWTj8khJZxm6g6AKUsqyBx3B
	 9ME8uj2jAvt9iF2mbNWGz5aakB4/BDgJSXDw2lNalKESwov+CbaJW3TqxcFfXjAZyG178
	 B8V+H9fHffxlE0VsgUMrI01r4FXM8SYatxoFJ6FtTQNSVt6guOlomvTLZZnOS0KOSwV/E
	 RczIkw7vSJWULG01rM8ceXRf7E43QoJ5K46urxn9quQ+c9qLQ/mwk88FmQStRhtUdAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534662;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=abyBDoSPZLlnZz2C4HuEuOGir8rrzrrC1VUYUnnZHeY=;
	b=sj8AuQ2oaZPArd6KrfRP0B6tw5Oo7X7xuEakTipbF2yN0QMksul+e84vuMdljlSFw9Ve
	 bUEBchZu+ZDYGERRlzDfUwRgHVeuYRN7b5WU2oLJWDYwF8CCtkYqXSq5BsedJCeEAoFON
	 Nq6zd/KQgkjibog7T/hazV349dtIfpkh6agnAAD8V5dEGgWGqMZ7qsqiEAfmz26KKja5Y
	 zAx8laSgu5iEe4QWQfmzotvw5oOjr+1+RD5q2gwYk4XckDxlLWYeBMQ9jZGDqegbc10OV
	 U3YRV4UWFelHYI3VIx98gw+jV+WDnouenwMyGW8BjWN4ufn21KuZ2oNV3CgUE1P+X3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+XfjtYN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6491E606A323
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 19:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+XfjtYN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24CB21F000DA;
	Thu, 17 Dec 2026 19:11:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534662;
	bh=abyBDoSPZLlnZz2C4HuEuOGir8rrzrrC1VUYUnnZHeY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h+XfjtYNyE5Alqx/PSize/tkCkGVkr/UejBK9K84DRe441Bj1uw8vEGGAI+vas+ZG
	 rX+DcxOxeen16yquSfMbEu0nB+hHGDPswZuFY8pXwNb7g+5JNh3NB8lK1twn9dhlH8
	 hk2pyRcUs/gezCSxusCQJ74HWvXV1PwNSbksxieyMtRvG0+KB2G4K8NhwljCbeUpDk
	 yZhiNvSsDOazDjMKXiRIhT+1yyL1XFtkFZSeOgGeanrQhWacLChFNJdhRTNUPPXVJY
	 jkRHoEuP7osVbyuNNqszzHdfyjvzinM6vA7X+ycTz1sx4J72AnFyG8HxiqgAbem7L9
	 6IWW3A5Is/fCQ==
Message-ID: <sashiko-outbox-276007@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] usb: typec: ucsi: Handle composite error masks
 and retry -ECOMM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Madhavadas Pottekkat" <madhavadas@google.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217185756.3837321-1-madhavadas@google.com>
References: <20261217185756.3837321-1-madhavadas@google.com>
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
Date: Thu, 17 Dec 2026 19:11:01 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("usb: typec: ucsi: Retry partner tasks on -ECOMM"): 2
  potential issues (2 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217185756.3837=
321-1-madhavadas@google.com
