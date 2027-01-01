Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798824649;
	b=Jin76q3nI2j7/sEUViyamVSc/T6ZirL/dufR7At6ODlMzu6BnOP8Z/n5vTUq3wCE8T0B
	 yBO3K1tHfvMadWTNyVFGDOJjTL220PjIQJcnS6N/J4bhOJop7cklpKqmtoy27+CUi/mfQ
	 WHk4aGi+wNXQeRnwR63NEpaxh4eEqrev/cUx45c937hhXC7eWFjj0UP1m4Mk8kWwYm8vn
	 zk/BpRzUptS/D0NPOIvAqmfj0SzxH8+fkMrKqws7KYEh+PyVrd6qOXyLhnBIdkcsjXqgH
	 SocdZhhMw7sfvTbf97PHhESZKnohsPsixziSG22JIdk27xIPqDPxAk9NJp742BvvgRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798824649;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wPQJsl9BebBEb5Iwu4MbBnUdXvXKXPVy7tr33Pye1rA=;
	b=sPl+D3YarGkyI6cr9bRPO5RlSx6wOniY50gpUJNyd2gGtTQzONUmDxgls4h9TAEhIm7E
	 raCwcEpFLDP/I3D35OVVjHVHy0hBZGs8nJ//yNCkHttDt/UgZH9cfjQHjHpSBOGbEukZW
	 ZQrEk+2iSkH5Ia5MagCkOCHy3zGJdO13q9yTV3b4fTnt3ola/5Qh0w2Ddpg6LRnA04kgq
	 R1j5Uo8gNxnVXtckwmPuk7kYoTxwKhkjC+SxasBYCU1gc4MFYCXDjcSahD8ji4Sd6ileV
	 qb137t0HZI7I4hPtQP61VTIDkgxszFS0sgKvcJNg6ozeF9XKGdCK8u13SilM5bnxJUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wab3JOXt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09D06606A31F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 17:30:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wab3JOXt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 825461F000C4;
	Fri,  1 Jan 2027 17:30:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798824648;
	bh=wPQJsl9BebBEb5Iwu4MbBnUdXvXKXPVy7tr33Pye1rA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wab3JOXthT7nFbCMhBAdTl8IRoZNq1HJqyx1iPwzpNAykfvG58HZXJDIFkimtxqA6
	 stE6Thf9MPcDPArKLSG7sp0QmwwS3CzjablvWqI9BtCBOhldz+LAIAarvPc9woXrSv
	 kfwC/lEW3xmlhvTd8Z7zHkK441AQIJC6Kf+Q4qc4YNOOMDZBMgRzh5Rx0aT9butEzp
	 0VmOXw4xuGeY0ZVDebwCfybJBa4DNPv6lMs66k/krW63SDvvjxuyiE9qaaVTzuhiZi
	 U4U2lnI9Dwb5hZ39V68Cy3goFV7iUNkg2BDkg3QqpxZDhgUNMmDsuoA/9B4Vp5V7Lv
	 JVJVcWAvrLkgQ==
Message-ID: <sashiko-outbox-294889@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/2] driver core: bind an already claimed device with
 drivers_autoprobe 0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Thakran" <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20270101171207.1082417-1-vineet789thakran@gmail.com>
References: <20270101171207.1082417-1-vineet789thakran@gmail.com>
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
Date: Fri, 01 Jan 2027 17:30:48 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101171207.1082=
417-1-vineet789thakran@gmail.com
