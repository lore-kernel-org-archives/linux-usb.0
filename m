Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005350;
	b=XbveUkCSHYjBC1DKzyvR4mzSAgnb4Z/sZqYQtdKkPtbM2kZAGjkdEdpDTRMlqequcjNs
	 NVrGqlaplsbDf/k0Jp4mwra1c3OBf/79VtKq6b12gZktevEaxdgXp5VNd9NtdKLDZKOYB
	 ivnB97J88cyt9iEOkNIe/6PmfZJUXNUKnkohH6lLO1E841R5Wcw6mHJ+qScfIZx2FqIV7
	 JI/8TePm5yxj7RVDp3B8k8JjRTlnTn0fXt3suX+lKdHBR19/mHLCboX+U8QmJj+fadjjW
	 aHc9TVdwLkMqe7cqaEUnLuIFZNwwEMLc7fGM1xhtobngzPBvi7dotjKdVlcCLF8TNlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005350;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SkadJ61+/7L2+eB+/cKKOItn+6sv1/ljAfj0xozknVg=;
	b=qhSILj7LaO7vevbvU+XanRHbk0SdOve6Hbgk8/tm/X4o/dWomu2XMMTQVC1/p3Pyh6RT
	 PwfnMVulLXTT3XdXLyrfzXDmWV+56l15BR6dzoWSoAC2zeUV4F7OHf49hRPWuzMWshabW
	 q3wJe8e4+V3KV4XGPib1nocFWNkHaQeNRp1TQBayyzJF1m0eKXF0UmEXfzQkZ15S7ZJhq
	 zuDBR763+Px9l/tQKUtOZkErrFKOcXpp2hit7ySpGESub2IX2TJ6pGdiZCs5yc5i3OAJ5
	 3Blj1KSPejNhGsWjJuwowSlrafumpA7E1dQoaGkqNiWMh+ZmvY0TH6f//s6vyBHAdXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a+uh4sLX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE685606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 05:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a+uh4sLX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 189431F000D9;
	Wed, 23 Dec 2026 05:55:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798005350;
	bh=SkadJ61+/7L2+eB+/cKKOItn+6sv1/ljAfj0xozknVg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a+uh4sLX0L+k1AsllupJmQ/yKPRlZhVd0q/YAYfzQYfN9NKhEwG1e6FBFCz6QkfqA
	 hoU/5GysHRcj3+Zx8t2Itn9r1QaB6F6EXNWSt3muuC6Lx8gqPOC+MMg1E9lJcwl4wK
	 6E+HLvAuGoAmFzxTQkX7CgsmZMQ6Cz1Rjn1lDlKc=
Date: Wed, 23 Dec 2026 06:40:44 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>
Subject: Re: [PATCH] usb: gadget: f_ncm: free the pending NTB on unbind
Message-ID: <2026122325-breeding-monotone-be5d@gregkh>
References: <20261223042302.4184323-1-zhenwenliang@google.com>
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
In-Reply-To: <20261223042302.4184323-1-zhenwenliang@google.com>

On Wed, Dec 23, 2026 at 04:23:02AM +0000, Zhenwen Liang wrote:
> ncm_wrap_ntb() collects outgoing datagrams in ncm->skb_tx_data and
> ncm->skb_tx_ndp until the NTB is full or task_timer fires. If the
> function is unbound while an NTB is pending, ncm_disable() has already
> cleared ncm->netdev, so the timer no longer sends it, and ncm_unbind()
> does not free the two skbs. They leak when the function is freed.
> 
> Free them in ncm_unbind(), after the timer has been cancelled.
> 
> Reproduced on next-20261210 with dummy_hcd and the host cdc_ncm
> driver: unbinding the gadget while it transmits and then removing the
> function gave 60 kmemleak reports from ncm_wrap_ntb() in 20 cycles;
> with this patch, none in 20 cycles.
> 
> This problem was found with AI-assisted search for siblings of recent fixes; I have reviewed the analysis and the patch.

But you forgot to wrap your changelog text :(

