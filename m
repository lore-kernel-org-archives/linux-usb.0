Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431747;
	b=K3/Zgy1/wP+RAqoRvd0W5K5p4J0IBQWv+vYBcBSj47rF3/HpER+g3lizzycJG8ZL9TF4
	 MjTRni/bVz0rJEiE3l+kd/hm7n7RKkrpjPJ5D8LqvUXKfebC+5vzy9F0jkRkndmRUvbrA
	 11f2Xq6OX4efMewi8Kvac4K+eVU57BWMZmHbM6HaniI55Kg3naCKkleaTf90A6JdK+Gjt
	 cUZzdE0Ayrl++IHhh0qK4amfzFPLG3oL2BeEssqRkQ7BcXMjdMiG/EmT3LidejDzj1LW9
	 ZqMxziH/1GiEH3pjSNTtjkTGC1Cl0ybMBeEml3weKNIvxV5g1XAKxMD60R7gS8ikpJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431747;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=brtXuIUqGFv0O05fWT9NwO3dkOv7ee59svqTCPFiR/Y=;
	b=J7V7vVqnhjWn1OHqBZXw2r8McFmaIJ/vOy14krN/20cRxZUEM365rbsXXwVHkri4mtcQ
	 ELiT3uH02H8Rh4k3w+LmEyN6dVZi3DeKWpG2039KJHjP4srBx0azSy1AEiVrrCcSkh6G8
	 0HyCdNK4VcudQF+1Xdho5Hl+aYAnyN1AHVaK2+4dg6kHOo+D1ribiUSnI/RqO9oXr0Ezd
	 4U/n6bQc5qBXyRXhcuDqDDDkRhyWVF7giqAF9A+z5/1CVcCj+aoIDKTI9V+MLi3RFUCwv
	 LbzqD1w3ds7krTiMMdLYelR0Kdwiq3+QdqHwxj6y5Kplt/ATG8bbM917/6LFGXvVsdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RaXMXigM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1548B606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 14:35:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RaXMXigM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D01F1F00936;
	Wed, 16 Dec 2026 14:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797431746;
	bh=brtXuIUqGFv0O05fWT9NwO3dkOv7ee59svqTCPFiR/Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RaXMXigMV4mDddD5jeKJqeDwP/lnO9SZUmA0wD3dZ5B+Lbz7aH0AtZ1WDmFlK4yhC
	 XGn4Y8PLTIdrakDGaDcdVamOWqqY1fZ9NrIEmZWZ0CEnWDKNDlBYWp+PrnfDRpbCZu
	 8WNy4KL+Mv4q/4EZzxZtKxjqZpd/UWlyCP3y/k6g=
Date: Wed, 16 Dec 2026 14:55:45 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Minwoo Choi <binast.c@proton.me>
Cc: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	Bastien Nocera <hadess@hadess.net>,
	Alan Stern <stern@rowland.harvard.edu>,
	Benjamin Tissoires <bentiss@kernel.org>
Subject: Re: [PATCH] USB: core: Drop wireless status interface ref when work
 is pending
Message-ID: <2026121637-countless-alkaline-0f7a@gregkh>
References: <WTKHedupn2XvH39cPMqkyLyv9uC9Qx57XqX0XrggI6aEaaWplwMrFJ433rLdiKAPCC_WTBALY4GJXlhEibAXVbYTUPNpEKFbgDFZFdAFFPQ=@proton.me>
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
In-Reply-To: <WTKHedupn2XvH39cPMqkyLyv9uC9Qx57XqX0XrggI6aEaaWplwMrFJ433rLdiKAPCC_WTBALY4GJXlhEibAXVbYTUPNpEKFbgDFZFdAFFPQ=@proton.me>

On Wed, Dec 16, 2026 at 01:49:51PM +0000, Minwoo Choi wrote:
> usb_set_wireless_status() takes an interface reference for each status
> change, but schedule_work() can decline to queue another instance when
> the status update work is already pending. In that case, the pending
> work drops only its own reference and the new one leaks.
> 
> Drop the newly acquired reference when schedule_work() returns false.
> The status field is still updated for the pending worker to observe.
> 
> An x86_64 QEMU KUnit test forced the no-new-work result and measured
> the interface reference count. It remained at two before this change
> and returned to one after it.
> 
> OpenAI Codex assisted with source analysis, code and commit-message
> drafting, and KUnit test preparation. KUnit was run in QEMU.
> 
> Fixes: 0a4db185f078 ("USB: core: Add API to change the wireless_status")
> 
> Signed-off-by: Minwoo Choi <binast.c@proton.me>

No blank line please.
