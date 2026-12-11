Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007050;
	b=QKdF02JUOVjBDEfRb/+s0Nt/nGigSOGY1zHd6es/YW/ec7NrTmFi3WlvlUidCcQ/eL8K
	 y+8Yyn2EUm941ep4smLcFdNOidm/hCHfgYcnS8Ol/ssppLH30jecOKLNweelrWjQJYqnC
	 N5Und/NNHzB3hUglhELYjMU2/DRzuT+nT3Us59tsWgxYI5LQHCZL2fLBa4L+0jrsb0MM6
	 uw8VcWt073w1JaKFA5tudw7CjE0Za7qxUZRs1xlA+DCcHiG+BqnYazp9t8mt7sRDtQ9Sl
	 fdcCeNt6eF99UsHt9Q4uxt+KV0EMd9oBtrBIl/P6JBWMxXCoqhlG/nR/TVHgjhpIs1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007050;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3fWijy0suN26b/eZp4UgsUR0JtFZS9m53A/h9WdgRGY=;
	b=ZE2CwOL6N7vMF38r6ke4D5B/0Ru8SGtQnt6RVNuHAEyPXX4efYJ0Ivd4zl1zYK31DgGH
	 g8Z2dNIlr4cYniwCf5MEfYKDJVL+b/bLmMWRR4MvdnqwmfrscV6eLyeZq3QJ3zlgRqCn6
	 31ATcdJjaNy5dyyb+ZXMEQczEpjOewN/AKGRhpfh+BAG3laz88uPWwv9b0vpQjaKZtIhM
	 nXp8GOQI1iErv5hgeF63JuLMU4HZydJ7aQMCyp81bXSo3c7zhDbs8vL42gQOdCE5Bswti
	 5ZBQg0bpBzLUL28k9Pdkh7ypQd3KLic5h5xjF3zZV6cj46gjve/+SLd/ldTmgpH1DcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRoXeGOc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6C4606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 16:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jRoXeGOc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E7051F01567;
	Fri, 11 Dec 2026 16:37:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007050;
	bh=3fWijy0suN26b/eZp4UgsUR0JtFZS9m53A/h9WdgRGY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jRoXeGOcnHn8u6InVhBVHWkqbhWD1+BVzoSZFIpV3IhXSFSHFoH6Sbq4KrPadxpO3
	 rZEnnQYO4u7FXVaD8unzNhYo4zwEt7TnvVQNXzx8q+1Uk4xOIcqlEXo2nE2gs/vW8e
	 ysLkCIED91uw89RSHfpk74mQ3H4kqt6n+AF6jDV4ojIi85IXExjAhY962pl3LvTTJ/
	 JgZwf9OkgDafshvobLS+ferhznjZIYLjQn6KsicaLkyXc0iOZYwwVmQELKrJTUM5gu
	 J5jdSLwoBpGbDkP/1yIkxlnDT2ZnSWTgMMkKo5EatYUBAOpU52ol0G+aIOjmckb+H0
	 dKjIaEtG28Zjw==
Message-ID: <sashiko-outbox-263981@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/12] xhci features and fixes for v7.5-rc1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathias Nyman" <mathias.nyman@linux.intel.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211160854.1094953-1-mathias.nyman@linux.intel.com>
References: <20261211160854.1094953-1-mathias.nyman@linux.intel.com>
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
Date: Fri, 11 Dec 2026 16:37:29 +0000

Sashiko has finished reviewing this 12-patch series:

- Patches 1-7, 10, and 12: no issues found.
- Patch 8 ("usb: early: xhci-dbc: Handle out of bounds xhci-xdbc..."): 1
  potential issue (1 Low)
- Patch 9 ("usb: xhci: Relax high-speed bulk max packet size rules"): 1
  potential issue (1 Medium)
- Patch 11 ("xhci: increase xhci_handshake() poll interval to red..."):
  1 potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 8, 9, and
11.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211160854.1094=
953-1-mathias.nyman@linux.intel.com
