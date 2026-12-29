Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506602;
	b=gXC6eulP0HhOdnY26WTr9tWvJDRRaUax4BZipg9zH/6TBueZHte6vn1idnobpIkPzEB0
	 Ad/pQqDD1k9WoztVI8m0Ng3ag4g5wueC74B+ROuqdMfMI4zAcaiuapfAgRaCthlUBSQDp
	 aLBDOHhD1eOaONphhf17TaaUwULfqTis/MbqVIt8PNPYQK3lkYB143VtmeEgKNDHFPRPV
	 jRYGcRwEeisbT1mzL4f1niv5ZHnMOwjPZEznGyOrdrcIymzK7NUkYyYlvrYNa5OF2h2mH
	 5quoSb6ZCCutyk+Y62Zjgw2gyNGiIhxhClWDHaj27500SkAp9OyrK+SFR6mpTWj5hww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506602;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=a/M2zFy4ecws7w5SbCHHFJE76Mr1dLOp1D3i8Aolji0=;
	b=y6To0mRmVbTkgroW9MpLWXJb983HiY+rZ3Th7Y4A4hldPb/iUd8ec9wYs75mdeorxIza
	 kkhyPmR6tH7u56wtchuYVjugBCCTKZ35yo38BoEQUv9lUVE8/sB7q7KVu72EFYqcUXclZ
	 /9GPgOGEE9pfY2rHrAvLZsYwkjpMBkUZq6T4lkCws0OVo2D5fvcEhsqyzUPcrGydh41Lk
	 ysEs93mLxvBKm16rpPkPyHEJBKd+6LAROAomLhq3CAfL30T3HjzuZmPsZPRq6je8JifYJ
	 Fjj1a4Ql6PTtY594MUKhDjZ1j6XpQAg4+ZeqLkOGcPqhIMC4ZkdKC3LyHUbSsuHpUXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3TiOBnD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E9D606A31F;
	Tue, 29 Dec 2026 01:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3TiOBnD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DC441F000D9;
	Tue, 29 Dec 2026 01:10:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798506601;
	bh=a/M2zFy4ecws7w5SbCHHFJE76Mr1dLOp1D3i8Aolji0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=j3TiOBnDDT1ojj2i+rqkw4Cs+rktTaRFMHrv67fqEH++xZ7CLp8UjKnhMcdfmFOuQ
	 1PpaCYJS8jm/nWRv6bww2bySQgtpDFcbJ9mKTypFA//6YUU2wzYLu75ujrDA5SQvAb
	 04Xbqu2LATLqfLp3WXQyMC2G95UwjVuiAumckVv4QCGAt99kW6ws1rpfSm+5dbdix6
	 2asZdtwViN++ptRHHIKnmhiFCS3SWNjEqh4UVBNQXYKF3wKXYB4Y8C2QJAeoYbT9in
	 q8fNs04x4gE8sWqbqu6/U8TQNgikxmk6jMzZA7hBWJUJIHDjMs50ckoQ7itd3Wmnqp
	 078cXQmKERYDg==
Date: Mon, 28 Dec 2026 17:10:00 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Oliver Neukum <oneukum@suse.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-usb@vger.kernel.org
Subject: Re: [PATCH net] net: usb: usbnet: clear EVENT_LINK_CHANGE before
 reading carrier
Message-ID: <20261228171000.07db10e3@kernel.org>
In-Reply-To: <20261218085733.3906240-1-william@wkennington.com>
References: <20261218085733.3906240-1-william@wkennington.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 08:57:33 +0000 William A. Kennington III wrote:
> __handle_link_change() clears EVENT_LINK_CHANGE at function exit rather
> than before checking carrier state. If usbnet_link_change() updates
> carrier state, sets EVENT_LINK_CHANGE, and re-queues dev->kevent while a
> prior pass is already running, the trailing clear_bit() erases the new
> flag and skips the follow-up carrier handling (such as RX URB unlinking or
> carrier-on recovery).

Sashiko reply looks legit, either commit msg or the code needs
adjusting.
-- 
pw-bot: cr
