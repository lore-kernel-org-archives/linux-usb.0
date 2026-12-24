Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798135427;
	b=zKt8WK1enPYlb6iirT4i7EBkGRCdtg2TK0QiJwT9i4zuloTjsztjfpFoQWxE1Ps1S8s2
	 Oi1uS18elZYZFohjhczlg91VOtUE+RhLOLvuaHAUzEcPdDijt2TVr7AXlrj8us4zOnTvm
	 HkYIHQ5Aydk9mgPumenN8EU7gi91ch1vRUm1kGxGgsGSmjXXwPVjYYbNA7cNTWMSX0EHM
	 ACAGwXyoOwUCs9HnZll2CICe0Eq3Nvhm0Tqn4biiw3vG7bckELMJCsnC9K6fYnlJcfXSf
	 LHSPdRlTS6F8jcGclkc5rCF4GvTjsMMjGgOQvvijYho2KQU/ijlehQXDWLuZmwD4yag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798135427;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G//NaENJdlhFhgRz3DEEBceQW5WvBnZQ5hTxFJyiwvw=;
	b=4lXQIzFreB1vZPo0odNFZzAxKO3HhaJPkpV87KxSMq9/BQgJn7gXlxsdWsvXFOrCeYL2
	 bRqQhpqfFtS0cZKi/xnTG1qfnWQQ1zK5IJsE78TCvh1jMmnqo4LAWCcShzTqYyxis3t4B
	 Zvnj9hyhxPYcJyeBM5or6OGltp8Pr25kjF1AyKoje9StMBwqStA3EqfttRRQ6fWLt1EjK
	 OX+fgMc1M3nrozNamh2pKC5tU6P/rvQA3/m4mfRINlA9AwXW6GvuNlqzL536mz+nM9IQL
	 plHxIqBSIlbr6Nlqxl9nJaYZ2fRgya/LRYhSDN7UQC/uFkszLXvtpVFes59jqrsRxMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7KFUGdh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C177606A31F
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 18:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d7KFUGdh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EE871F000D9;
	Thu, 24 Dec 2026 18:03:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798135426;
	bh=G//NaENJdlhFhgRz3DEEBceQW5WvBnZQ5hTxFJyiwvw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d7KFUGdh14ZEqTHJJcl+3xiOwURjfvYy+EI14meKoCXRNd5VynmZ9UeivBu38Wu2A
	 i1iQZTPoGEBtRLGLwWcwlPQgxnl90wZd8Ff4Kos6I+vnbgWOj+dlXvyP3un4+xySxR
	 mM1NRQWzQB+eqYXhzdc4De/oPlmbU9cQJuus/KESfNkxEOBT32vrhmizslLXRlmEej
	 LUlllKvW/gTaSHPpidyyQcGDOIMRcu2BhctPSk/KCnd1e3J75zWjqtFPOPDrANBjyT
	 PAYtnHdQQwgcHJh5iInLzk+8PxsNY8kqZ6+h5BNKporvqlhSsXmBlGnlWTRLwit1uE
	 U+1kw3rd08tqg==
Message-ID: <sashiko-outbox-287578@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] USB: Fix resume of SanDisk U3 Cruzer Micro
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cheng-Yang Chou" <cheng-yang.chou@linux.dev>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261224173342.14067-1-cheng-yang.chou@linux.dev>
References: <20261224173342.14067-1-cheng-yang.chou@linux.dev>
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
Date: Thu, 24 Dec 2026 18:03:46 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224173342.1406=
7-1-cheng-yang.chou@linux.dev
