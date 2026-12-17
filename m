Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494802;
	b=s0isLNsEu3Vl7s0hMhckjrPk66M0morK2cT+xg93d/my1Uu7c2tMKvj4PNge9N/RFtsU
	 y+xvGtIQ9iIDTf5Z9ebZYPSYuZ36oJNOhBbho/U1RqrSMHfA0Lu/55miiQQgn/5HdG2ev
	 WAdqMKG+qAP1mVLiN5/U4fdCPDwszQG6kC9XZkywFVXazrn0qn7tNAaz3fFT8rU6Cb2sV
	 sfg4a2frKGgmtAh2cChBYmUPmrkPz/wNeZZdIcBgQldHv/iClBBF/nkUmiop6K5ZKmTz+
	 mxJeLbPTV7h7W5/SVFlvyOmAJM4Q0455zqGVOnZ++D5vtP3RiqvqBuXvISLqAC8qDuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494802;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p62X67pqygseF2mF/Va7YPd0Ri9qEGeV8Tg6jy2/7Xs=;
	b=C4dbVn0fhcnVEyDboerGKyc9ZyVMNtGgq8z4uOmUYAROYN12lEr9krF7f3fi7wKfDver
	 t7YC+B32J2gLo6/cTrtqqv2YGgjKLQbYCN+URYcsU1S7p0jQdQyvgMwh4Rwzq75gzBo4o
	 fDpmqn0QhP5LvhdXeynJ09KCYHhZkKqn233/MLpgNRYs3VMVaEjHLjgaZ9NY4hj+rfO12
	 qVNcgz0Cbr9a8I7jXtIZ6XCb9LG6NY7eUA9TcT1glpE75IAqFFZqbd+Rz9frtUtakIQup
	 OUG5FqMGCO2STFUWNYrin7mDpqexDBbkvXNpiaAwIkB1Hx0eYRKv55dONtyP+07ztyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGltvnC1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF20606A32F
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 08:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kGltvnC1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 332FD1F01564;
	Thu, 17 Dec 2026 08:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797494802;
	bh=p62X67pqygseF2mF/Va7YPd0Ri9qEGeV8Tg6jy2/7Xs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kGltvnC1i/HK7IQ0F06oNNfMMXFmfQ5kjBzvCxdxfT0Cb2DEFykCmPvnYM/bcaO9f
	 cFMLmA0FUSR7CifPt2kzLHrkhLO6knqHpPrvfChiY9vDOVDe2mQ/dE10JemyW7TxPT
	 1S2IGBMaRu3mX893cJ7Jn2xfMxiLKTVuc8iJOpWJHrLdHb//aWDud0xaQrdTovjRRp
	 nUPpnK+wrg8konIxTBxroU1zeiKaaKspf12gCT7Wnl2l4WshLRBWm5mLjy3yCCJdlJ
	 cam/I8TlptaZqBuDSHwgie/ZCGUDDztZCKRToD+1+5gf/C2VDJ3+9Ws1SnuJBJVJly
	 JQ49QDcCH3ogw==
Message-ID: <sashiko-outbox-274751@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] USB5734 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Stein" <alexander.stein@ew.tq-group.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261217075706.3505976-1-alexander.stein@ew.tq-group.com>
References: <20261217075706.3505976-1-alexander.stein@ew.tq-group.com>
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
Date: Thu, 17 Dec 2026 08:06:41 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("usb: misc: onboard_usb_dev: Add support for Microchi..."): 2
  potential issues (2 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217075706.3505=
976-1-alexander.stein@ew.tq-group.com
