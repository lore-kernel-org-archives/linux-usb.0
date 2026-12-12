Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091673;
	b=3gcaF9nmWfBha4AKQFbNdbanNrJEJtY3UjlXavLYuYrPa+SV5tjwV5MJgONxBlEPyo/Y
	 blTjEdtZ51bW2G2APhl71nHBZY8TJPHa0iOFMNpfuuh5myeJdeeB/YxHsADL9oaeuWZqo
	 buSqzDDySDgLMh5xFjWjl1+wUC8OjGHBzuUDO9zF8DwThTeCI8Pay/t0q5Yk4IxUlPkFS
	 dSU7moCwzqxDse7emQA8eJDGdPe0YxG5Maj3kHx3NjK27oKfiTxcml5kqGq25gEG1s5z4
	 G12CyckUFoa72NwoVYjSryX254nVjekuYNV0GT/gH62tixpsm7mTIENf4W9X44aXOVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091673;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=j7gXjfvpb8W0H7IzgP1nvRC85JDGL+H/RRoJZTsop9Y=;
	b=QeTCxcSXj0uFHvdL96mLqPpSaY+3YD3ZrdtizufzkDEg5QTF3VdzLCOZ7+wgb54oKdO6
	 gyKQSMNzDwrSP3d3XVS04mDb9JXY69H9owjrTdYCqWGtmdbgijBvxe39RE6QRupneipId
	 rWvHw/FXEpLe2brgubf5f5lS+XwNQyyBh8asZew/A1NRTZ7UksfM7CuShB9qXtH6dzAZZ
	 QUWyJGipcqqtwqeKHWDfZjFzB5H4V3X4nNXWwFD/11POtBE3b5EU2227vAJ2BYHIlnJgn
	 LCHAogowe4VG+W7ZRR+wN+0QapIQkRK3C1DjJQbkuOwlx2X7G6qHnNJF/tXNmbL/ygg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zwGaGsNw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F59B606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 16:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zwGaGsNw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B06E1F01562;
	Sat, 12 Dec 2026 16:07:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797091672;
	bh=j7gXjfvpb8W0H7IzgP1nvRC85JDGL+H/RRoJZTsop9Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=zwGaGsNwk6hTU+NPZ9twLKZhPFoHuZvZoL6MPIySJ/t7XAMJAdqwbFlQAFg0/tM4d
	 rMkk2hEJDB4ZgsSvx60kqfGE1Tq5Mj6gg/5bu1Ry4bis/M9dBdS/+4q0bV588i5bJY
	 oWwJq+fLK26HOuMk/0Rhq3tdU1kNQijB/Wg5UjEc=
Date: Sat, 12 Dec 2026 17:07:47 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: faycalbaklouti <uugzozefng@proton.me>
Cc: Valentina Manea <valentina.manea.m@gmail.com>,
	Shuah Khan <shuah@kernel.org>, Hongren Zheng <i@zenithal.me>,
	Ignat Korchagin <ignat.korchagin@gmail.com>,
	Suwan Kim <suwan.kim027@gmail.com>,
	Kelvin Mbogo <addcontent08@gmail.com>,
	Endre Kollar <taxy443@gmail.com>, Karol Kosik <karo9@interia.eu>,
	Igor Kotrasinski <i.kotrasinsk@samsung.com>,
	Krzysztof Opasiak <k.opasiak@samsung.com>,
	linux-usb@vger.kernel.org
Subject: Re: [RFC PATCH v2 0/4] usbip: fix residual wire length, ISO and flag
 checks
Message-ID: <2026121222-prism-refining-4f02@gregkh>
References: <179705376184.2692759.3157093445238577862@proton.me>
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
In-Reply-To: <179705376184.2692759.3157093445238577862@proton.me>

On Sat, Dec 12, 2026 at 05:36:13AM +0000, faycalbaklouti wrote:
> I cannot add a Signed-off-by line: I contribute anonymously, and the
> kernel requires a known identity. If these fixes look right to you,
> please take them over under your own name.

Nope, not allowed at all for obvious reasons.  Please follow our rules,
there's no reason not to.

