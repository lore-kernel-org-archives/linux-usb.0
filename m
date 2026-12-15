Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320606;
	b=cUyGhMIYzHirLnfclJniDyGTejTuwUNvlfQr+AlwmigHzYEcCaq4vmUp/vYd2jXNgeId
	 9MN5SQ+IkKOnK/dvYWujahfOp+t39+A6DcGVSRM03+Pg2TbwV9i53B7eti05vLKqTMwtx
	 NVPO3m2Mu+PShN4V2OzuCtUBMMnDavIKN6NWboLmSc+A9pzDPg7QdGEPLDLemylmV5m7X
	 wY3eWro2rThrN0K/pl9eqiD6KC59LmF9ucrCGP/uJZ4iAGwfdnZah8ZycPejQhahJ9aBP
	 A7simsKY4QzFfKaYh8NWQqxaZd2Bzr7fjn2OgRPdnuHQXJ/33LcjhQDT6DuqBM4jGMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320606;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KR/8Yto9UQ0YVtU5t6FsIUR/aSARSTZrYdgli5mbExE=;
	b=sy46GOURUhrL/xLu37nx6o5MIswVBSxu/2CDLLPKnvLJo3Ss9/YEPmbaqrvuVh3BVzpb
	 x2hmYwyIOGbHJvvczgXc+Mu6ATtfiimCPZ99OL6AGWLVVIKU8BR6oZ9PjiQk+mwxeV/75
	 TCkSCAip7A5MzwraOrnRHrph0ZeM0XNqTA5CoJIXXT5M/whXn7/palRA4RIuSZ1G1gUXq
	 ePjKIxmpOMBv0oTkuLzoCUg+0WAD9ilJo6ClO24TlmVM/Pyy+vtTZDaBWV0KA6nEK/ypg
	 ApHVKSmwggrdt45rzj3vEb6AmrUHCL9yBOYNp3WPC4IsKDEaN8ie82OaLXVwOFsLi6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xmT0Y4ro;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46479606A31D;
	Tue, 15 Dec 2026 07:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xmT0Y4ro
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ABCD1F01564;
	Tue, 15 Dec 2026 07:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797320605;
	bh=KR/8Yto9UQ0YVtU5t6FsIUR/aSARSTZrYdgli5mbExE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=xmT0Y4ro1V3a/6+MIDwo+t2xiN23ZlCdaijBfWJiZfr5Lgvf+z0ZNgihTZTiDhPRO
	 qsCmgeHDrVDEWvhEZxLrd9v5joBT5eda63OVnuqS91eiXTF6b/XEet86Ol+m0afSTI
	 46pwTY8NaSWOsPNYkC/g5gnsw7NTQbJtDOsSR270=
Date: Tue, 15 Dec 2026 08:33:10 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jameson Thies <jthies@google.com>
Cc: Andrei Kuchynski <akuchynski@chromium.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	Benson Leung <bleung@chromium.org>, mitltlatltl@gmail.com,
	yzddmr6@gmail.com
Subject: Re: [PATCH v2] usb: typec: ucsi: Enable notifications before
 registering connectors
Message-ID: <2026121500-stiffness-retrial-39e4@gregkh>
References: <20261204012637.2469388-1-jthies@google.com>
 <CAMMMRMcLAmAu7ceRK6+dbt=2U8DYPhOMFsxiv6yWmi1QrJUR1A@mail.gmail.com>
 <CAMFSARecv6Q5ysuwidU8Cvr=05aTyvZuLXu9+1dA1zb7EkGq3Q@mail.gmail.com>
 <CAMMMRMea4KRVtokHJJaFp0XkWKwbFJC=Pq2qqwdmpODsbK4JOQ@mail.gmail.com>
 <CAMFSARfeNR=CeAzVNELQg06Nuui5Hx0c2kTSedF+SzpN3eNmLw@mail.gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAMFSARfeNR=CeAzVNELQg06Nuui5Hx0c2kTSedF+SzpN3eNmLw@mail.gmail.com>

On Mon, Dec 14, 2026 at 01:29:53PM -0800, Jameson Thies wrote:
> Hi Andrei,
> My concern is that the store to ucsi->connector comes after the
> unlock, so the unlock doesn't order it. That said, [1] puts
> ucsi->connector under a spinlock. If that lands first I'll rebase on
> it and drop the barriers, which resolves this.

There is no context here at all :(
