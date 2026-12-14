Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288888;
	b=4S/+uIbJFFAGvDZj52v9AeuqNKfaPzNMECjGP74RswD7KUhYLCWtSXrmA27g+mDgg04l
	 f5GKk9O8TSbE+LKQBbnFQuYODZ1O2692ISGX0PtIHOxlvIrYctR7GkdRAvY4UoSIAsYhL
	 RawT/A+Q0uhfl1qyeNISUBT+f51qTaBpTyd0XN3YflwrkOuf2/o7jKYdJDy3kegycH5gZ
	 AVLl7m+BAttkJ95woWYlp41amlJQFZP/lKVPw09zQIkpjbZpybgJvfoC+cYRxK2ypG0KC
	 YxMHws9PS7E7YquF1CkO3V0q940vVeaVz5n+5uFcZ9qNAYfKS84VZl7OU8ObkMilUGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288888;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O4so+aDRkKBI4nwVTWgWZik/noUrt2jD1deYeAwPqBk=;
	b=KDNIPsqkpitSDYLz7sbe6D/VG0pTzBRzsVr+ldFe1+7FZv4SrJP4Kegq8iOw1JREIjII
	 dqvgvxMbfbTfJgvmT/9+UaKAfuiAQmSM3MGyfY3ef4Cuay2QHk6ojdopKh0p+UDIgInwU
	 RdEky80apfKKDuXNlagynVJWI6UNBZzyFx3Mc8gqegou3gSW/0zBktRiQ0gp+YrCEB5dI
	 Xvdtb/uxqXfpxtbYwVNL2JWhCXnnZVEP8gQtUWvCQoIh2Q4tcoYlYZeCCRcwNQsuS+mIX
	 AbzFmEoyJFSi+nkeW9G+qD1jFX/WEZtrnrBswfmTExsiCNFyiHLv6gqx9HuCKfH9ikA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fo5mGNbD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19243606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 22:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fo5mGNbD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 963BA1F00936;
	Mon, 14 Dec 2026 22:54:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288887;
	bh=O4so+aDRkKBI4nwVTWgWZik/noUrt2jD1deYeAwPqBk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fo5mGNbDlHUgfUWgT7eoqljZ0s2LXLUYaAa/1N/HTkb/wyVwguBK+gEx3Hb/PIbq9
	 9Qn+J/SYXfb3ncZN48OlQSvLkeFERywEN/Umot1Hcq/hpoesFgGANXe7/+0Vrpbl63
	 yumY0VxUasPSh2NO/xG5OmuBmDPeIZT459/Urqv71WSafXGQRx8qVcch2iHbQMcTvP
	 iuoePTgg/59nQNfiR1YH4+HmI7uMQGEq0zRaLkjm1s+219IFFuSsXZ26PY03ZWA/TM
	 dM4l0f/PHd7b8yQeGhd3ONvJ7uu7jSIgchcNpAWvdWsbm+AVG4aR0jNQdpmxpjESob
	 8elUnZIqJUyiw==
Message-ID: <sashiko-outbox-269588@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] usb: chipidea: udc: fix enqueue error cleanup
 and deduplicate TD freeing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Elkin Cruz" <elkin@google.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214224159.2498481-1-elkin@google.com>
References: <20261214224159.2498481-1-elkin@google.com>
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
Date: Mon, 14 Dec 2026 22:54:47 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214224159.2498=
481-1-elkin@google.com
