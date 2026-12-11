Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985240;
	b=p09KvErCgdBCLoWIgFrPwt2lgE9JD6muNu7V0Dzt3oIMqqHMTlh28jEM8VcD0LS6RNyn
	 e9SXry7PR23t/Z7qUV4WcWIhepHk7b/kuUQzeclhdgVHXiMBlu59BBQj/zDB3nHh3i4Al
	 TBNtGhpl+NJL9amXyQKiumjSGsGoSgOSX04IigCc1SeivK8/leAU/HQtSQh29g3SRWRR8
	 3PkLdHuruW5PdqSKkwWWiEbgcGNjne6i5tDdUc/0MXVuEYsVSkXcAxrbzCzXNK1oZku22
	 trL4YjOh+0YNF8b5MPpM3Qt/2l/xA4gZNJA6+aypQdYqaDgu96FPJv+h+kznP2XGPzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985240;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TQybC4RHppj0a+32SHFnfG/GyqyBnn6N/b25lu5pB/k=;
	b=BY9c4aLQzMzSMOtN5HYUINA7QV5y9dy7Yw5ikM9vCVGsZ4ujIOX6L04iQRYxL3awNd4+
	 Jph8uVan63B6llPUuWNzJS7vJMZO+y2CFsgGHTZ8jh73i1aBwx1qlmQuifPgzTXNW8Ktb
	 HR4CzaqYwQEpwch+ujuFUkypsPI0pcETouG/fxGx7PSnZKrBUnAAaAW6NSqCmpOwzuBlv
	 O9R77zfM0NF0Y+T9bsbtT/jfHZMu3ubzjqkztL9k0mcUr7mr8vnlmdqXp8Hs7Tgqt9f+Z
	 ToXTpRJL+iGZC4tCyO0TRY37OvbOPLM9L4WdX1+vilDTr4WUs9qFsfKx1ypCnlu5xZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ae3UIoP9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB64D606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 10:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ae3UIoP9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68B011F0092B;
	Fri, 11 Dec 2026 10:34:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985240;
	bh=TQybC4RHppj0a+32SHFnfG/GyqyBnn6N/b25lu5pB/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ae3UIoP9NobvkszjVxrFgDlDDrNlbn9MnLhHeJ9RCCnH9IBgANqnisvWzxuRPmvX/
	 j5En04rORK0sQgudXZc1Koh3aoehnzIemjERiIHjj8Bx+nu/20Iv1op0Jq1A3xOhlJ
	 fD4ZP0+Ch370lNSTrCGa7Ul5lfhXfViSK7AW0lP00reLIlBMXKZaY6+Iv3WIUoE9py
	 5ZGAWeaz2sYUbu+N/s/wBjZbqtOT+ktOnIRG1o7tUwlFiEfkuGwZJgBc4oIpnQpu4u
	 pei2iRCGEVEZMSBsz8Quot6YSLeTsuU8pnyttXZ1J73YxrDyjVsLCvyn8XAQFDLNV/
	 xlIT4JGJrodQQ==
Message-ID: <sashiko-outbox-263103@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] usb: typec: qcom-pmic-typec: fix Hard Reset
 recovery, support wakeup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladislav Poplavskiy" <vladislav.poplavskiy2004@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <cover.1796979655.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1796979655.git.vladislav.poplavskiy2004@gmail.com>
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
Date: Fri, 11 Dec 2026 10:34:00 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("usb: typec: qcom-pmic-typec: pdphy: reset the PHY wh..."): 3
  potential issues (3 Medium)
- Patch 4 ("usb: typec: qcom-pmic-typec: support wakeup on attac..."): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 3 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796979655.gi=
t.vladislav.poplavskiy2004@gmail.com
