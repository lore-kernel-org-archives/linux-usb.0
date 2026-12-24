Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100445;
	b=o+FEVY5VDfmf8trNjXzjupO8XRlGN40jbcmiqQrVh5HXZl9Tp22oP3EtT00tqpf04oLR
	 6j5pT4DQbUSzBVY9ayui3ATqX2P8nDg56lqDfckI5nyXdy/oeefaixPRps5dNA/ON9h1q
	 AEBZE3YqynFWKzCREjI6z52or1572NJGOvxodkjtB2hLFaE/dbz0xm6SFJ5/ALP0E+X2t
	 djfHWL1t0vHDbqPSQf4OG7M70Ikz45E7ev9DkcN3tB9r6rq9con4gUcEC2BjoJx+gQ3Hx
	 A9rld1Szzbh9eK8U8s+edVCo0JG0Y7ZhawETOfOcm381eJHJ14zAFWF2WT/uhio6LpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100445;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=80bLcQvKnUwkNlS8MNDzkY1+/u9AFzAFI+jgnKSnV/c=;
	b=hxf2tOq/AHorR/OffJPH+Io/0gl3QR+P910G8LAJWomv9Hh0IzPqnzDd2Zd65vzMHd5M
	 W2ZBrvJAG253/O/zfHwWEs7o1KQ+PoaIhYk+/x8Q3uYUOdobOrRE3LbXk30Rkmdo+mqGh
	 lwYPqDwDavyPvGFOFwmmhW8YlpP89b5NSMvwUr4Ua++u7GyjgVBVMqh9YXBIUyp+h2NCu
	 ubWvC7auXU+uEwsM0Lz3iLomXA8RdLixZ9I37+6a9xTJ++S2bbwbr1AK+KHvff57QuAFS
	 t3RnW27wKEq2DwQ9KNgze2n6mtKEFJJswnyrElvql+KhuQcb4/6Rxkp2bats1CvQmeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G/tevFMt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CAA606A31A;
	Thu, 24 Dec 2026 08:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G/tevFMt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AB081F000DA;
	Thu, 24 Dec 2026 08:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798100444;
	bh=80bLcQvKnUwkNlS8MNDzkY1+/u9AFzAFI+jgnKSnV/c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=G/tevFMtR0nTujbjixCHq6hEn2xFj8RKMJMssxP+BUZ7BonMcI6faXgeD8cysTIEH
	 ofVuWWORd6FI+bA00+1KZHt4uXCZurNpedIgK+XovK5BnbS2cUexg+5MT9fPYQ7V+n
	 lQu9ZCALMah9RMt/Ut6ANnShznMjAGb64bADJiDBO8PNHLnE9klNF78sskjbqYkZPw
	 +hR+9lIRqIBRutozOPSBKzBWicBF0iXflPYdzjfKHmTRp9wo4XCZOj1Scb4yTPOEln
	 rsMMVbNc4RPdXFnxgcOo45SG4JRRJ50bgpdUILCUpl98p9RMtiRAa4jEC/ReWgB++/
	 3p8EGnr68dEJw==
Subject:
 Re: [PATCH net v2] r8152: Initialize the read buffer in generic_ocp_read()
From: netdev-bot+sashiko@kernel.org
To: weidongw@illinois.edu
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, hayeswang@realtek.com,
 linux-usb@vger.kernel.org, netdev@vger.kernel.org
Date: Thu, 24 Dec 2026 08:20:43 +0000
Message-ID: <179810044357.179043.15078643372447287875@kernel.org>
In-Reply-To: <20261221-kbug-l2877-v2-1-ec21f8d8e4fb@illinois.edu>
References: <20261221-kbug-l2877-v2-1-ec21f8d8e4fb@illinois.edu>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message lists short transfers in get_registers() as
  a source of uninitialized data.

--

r8152: Initialize the read buffer in generic_ocp_read()

This patch zeroes the caller's buffer at the start of generic_ocp_read().
It also allocates the get_registers() bounce buffer with kzalloc(). The
goal is to stop uninitialized stack or heap contents from reaching
callers that ignore read errors, such as ethtool -S.

> diff --git a/drivers/net/usb/r8152.c b/drivers/net/usb/r8152.c
> index d3bb7ee9c9bf3..c2892b33b482b 100644
> --- a/drivers/net/usb/r8152.c
> +++ b/drivers/net/usb/r8152.c
> @@ -1372,7 +1372,7 @@ int get_registers(struct r8152 *tp, u16 value, u16 index, u16 size, void *data)
>  	int ret;
>  	void *tmp;
>  
> -	tmp = kmalloc(size, GFP_KERNEL);
> +	tmp = kzalloc(size, GFP_KERNEL);

[Severity: Medium]

The commit message says get_registers() "copies uninitialized memory after
a short transfer". With kzalloc() the missing bytes are now zero. Is the
short read still reported as a success, though?

r8152_control_msg() returns the byte count from usb_control_msg(). It
treats any non-negative value as success, which also skips the error log,
rtl_set_inaccessible() and the queued reset:

	/* If the write was successful then we're done */
	if (ret >= 0) {
		tp->reg_access_reset_count = 0;
		return ret;
	}

get_registers() also checks only for a negative return. It copies the full
size out of the bounce buffer and returns the short count:

	if (ret < 0)
		memset(data, 0xff, size);
	else
		memcpy(data, tmp, size);

generic_ocp_read() also breaks only on ret < 0. It moves on to the next
chunk and returns success.

That means ocp_read_byte(), ocp_read_word(), ocp_read_dword(), the
read-modify-write helpers built on them, and the tally counter read will
get zeros for bytes [ret, size) that the device never sent.

Could the read-modify-write callers then write those zero bits back to the
hardware? The comment in r8152_control_msg() warns that writing back
garbage after an unchecked read can wedge the adapter.

Would it be better to treat ret != size as a failure in get_registers()?
usb_control_msg_recv() does this and returns -EREMOTEIO. For this case,
that would reuse the existing 0xff fill and error return instead of the
kzalloc() change. Ideally it would also trigger the inaccessible/reset
handling.

>  	if (!tmp)
>  		return -ENOMEM;
>  

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221-kbug-l2877-v2-1-ec21f8d8e4fb%40illinois.edu
