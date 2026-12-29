Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798520742;
	b=ZtVy4/cNy9VqMQSOh6UfY1wH3ArS5zz0noOOirzRXZsh9A09tyeOffd9wCcqHOHsrAOr
	 3apDgZv+w/V1GJx6ilS/BPfi28ZJnsH50Wyr+XQ756U4pAla1HvcJT5sw5/7a35zlTVaa
	 2qy0kQqO6syiG1Fxod2pny9WlJRrXNUN2CnnGbJY3bCFgYLANK1liwv3yK0gGDK5yFZpp
	 5Nh4CP2UIlYcJTHbtwel1SSu6VJxSZ4dxf8JvP1ww1EHuobQYIcrnEYdjHCBYczimYBvj
	 fzHc5WRE5wwDCc8JUeqLQ0wDP/kDNKxJRd8pVSL3H3BzJxbT0TF54yADqg0c0KaKqNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798520742;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IT0mP1T7hHngCCMul0+FfHvSLZHU9gwTSTu1GwD6kss=;
	b=s5f79XVQt7U0656rqP/7QM0oybGD8k6QOJcILY8Jh2gwFEdskuex8JMh9TRC4bj/iTrG
	 7yBoLQqkSinO5P7WOPgZCTYrUyA38BMoq50OjW9/FG/mNWm5d/m/gkAndzH1oYcrYxjGb
	 tyZfG4UTN4kVnncVHNIFPcsoUB2Dk+CE7Kvdo2YUJ0s0ghUEnsjktbQN6q/cXhaGi5iRb
	 Cze8i5JKQ7YtSR8eXpu9Z3q/N6Mp2z8VFHddl/fuRzy7wUcEtluHQr9AQ0oEiAbP9vCRw
	 /6HIQWIKQSthLGJLTLfCN6oAVCUFAlRnzZkJ9pPWpIIkGCIOskmxXABui2OZ9XzEYYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y5j1ld1Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5B01606A685
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 05:05:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y5j1ld1Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AEB01F000DA;
	Tue, 29 Dec 2026 05:05:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798520742;
	bh=IT0mP1T7hHngCCMul0+FfHvSLZHU9gwTSTu1GwD6kss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y5j1ld1YTHl7JI12UZ4zGr8do3rCeOFO5hdw2RWiE8qZjS0xvNtv/wzFhmou4vu0E
	 V06l2Eat6dxTjo51zJn3Wlck7GMyfUKzEW9XBzNBF8TRy5xa6exZ5ifdOwPTFfSYRw
	 S1UuH8SBeRDvJ1+6GYbdaSaGf6BzaYYmvni//LT0xB9eQ36h3VGoPzLDtE72QTxwk4
	 gDBmqkGEoCkW4SJideZuPG7AwXLgc5d2czmBH3AlvBzqbBIUHHHsH4nIvHuvahW/cK
	 bXVasX+D9wxyt+v2+mILv/WEMlsKpZrVQ8vxlA5/USffP0ZvndIDcPBIr0DAU1Gm7O
	 D9hX6DbncguZQ==
Message-ID: <sashiko-outbox-291169@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/9] MSI Claw suspend, resume and ROM commit fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261229044056.600035-1-derekjohn.clark@gmail.com>
References: <20261229044056.600035-1-derekjohn.clark@gmail.com>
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
Date: Tue, 29 Dec 2026 05:05:42 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1-3 and 9: no issues found.
- Patch 4 ("HID: hid-msi: Track queued RGB state with a dirty fl..."): 1
  potential issue (1 Low)
- Patch 5 ("HID: hid-msi: Add a commit attribute for MCU settings"): 3
  potential issues (1 Medium, 2 Low)
- Patch 6 ("HID: hid-msi: Re-init on reset during resume"): 9 potential
  issues (6 Medium, 3 Low)
- Patch 7 ("HID: hid-msi: Drain in-flight MCU traffic before sus..."): 4
  potential issues (3 Medium, 1 Low)
- Patch 8 ("HID: hid-msi: Defer RGB updates while the MCU is sus..."): 5
  potential issues (2 Medium, 3 Low)

Detailed reviews have been sent as separate replies to patches 4-8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229044056.6000=
35-1-derekjohn.clark@gmail.com
