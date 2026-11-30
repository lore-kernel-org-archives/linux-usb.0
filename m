Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020526;
	b=QKFaLtJ4Kx9JxtkOEt0q7SehKJ2uQr/IPPlCk60LYL05ArQiRsLXX4LyO+VYHlcye33i
	 hgf5hS9AbODl0e1LwCdS19lUVC+6eIpm1ArqNAHSmIIilGdU0lrYLpPFKh0nLkau3bnpc
	 M1boDUH51pVNoGdqWLZ26G45uqDbhZRzvvrOu3DGlwONOeQncu1bUrdFU+M9xcCm2w8XX
	 gYXJ7WQJ0+kHZKzJSXWdWGEXkuuHMneQKEnV/DCF1PZNw/j8zs4LbZUCSwS6cc54yVUiM
	 eB1nLbtbyB62tg5S726c2sjdm4Sc6JE0ZWkPxnVDBW8eAGAEssmo4Nizn0Sjv84nQHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020526;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=L9E5l8dUBSuMlYwJkvvsopifiifcG2np3IhvglOgH7SusFQpSFcDcyj9Iq6alO648Rgx
	 uprC0QM5AwlQJr+JNZqIiuYrXMRLG96WitPAF6Mwg0oRSkQ5dqvzGfQQGTRT5JVCSb/i2
	 kM4E3pVuL0UjqrasHCdJqlgz9KyTRfhMb70URKoj8r20qunOUqLy5vCduPlzNQwd8SmXR
	 Iqi/Y6HCbTlXmQGLKTwbapEvVmJEWM4PUvJMpTtO0FLgcDpnEy+ZGEx437dO0q6FCJGl/
	 KeXhLemK0nrfbOL7C+ClurEhNESI91j9HH34aejfyrglYJ7Lk6Mxezh9XgftxCfi5zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eitg3pkm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0DE606A31C;
	Mon, 30 Nov 2026 06:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eitg3pkm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B801A1F00896;
	Mon, 30 Nov 2026 06:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796020526;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Eitg3pkm19PspFA8c9Tvz9vdVPgnOLhYdd+ZtaBZ6Ntb4PmzfGhBFfNuxiA0IQ9nM
	 aFrKvX2ElzU9fzM3sNuyJ2+pHefMBXUebbxs9BY982PZkouEsLkOSDKrLVda3xGU2M
	 97vgxkywAMDkmgU7lL+fJxky2//tMijdxW0jfDNyjk/8PNQwyQovs2aVdwNZ/D0va6
	 mOkOxmUVGfd/hCvNge1xU0cQylxGysmTMKUBPYpQS8vZ8bJ1D3XqpB9iVrgF9BEbv0
	 gh7cNQ4tZFfMql1epc4Js7XE8AQT8kY3wcLhHhM9LPK7Nd8CVoQPl+NMYr9kUeCX2P
	 8sBiG237KK5lQ==
From: netdev-bot+sinfo@kernel.org
To: Chih Kai Hsu <hsu.chih.kai@realtek.com>
Cc: davem@davemloft.net, kuba@kernel.org, netdev@vger.kernel.org,
 nic_swsd@realtek.com, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
 edumazet@google.com, bjorn@mork.no, pabeni@redhat.com, andrew+netdev@lunn.ch,
 mail@birger-koblitz.de
Subject: Re: [PATCH net-next v10 00/12] r8152: refactor and extend
 RTL8157/8159 support
Date: Mon, 30 Nov 2026 06:35:25 +0000
Message-ID: <179602052529.3305.10493189210590665690@kernel.org>
In-Reply-To: <20261130063123.2408-1-nic_swsd@realtek.com>
References: <20261130063123.2408-1-nic_swsd@realtek.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
