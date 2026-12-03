Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356299;
	b=zVaXbaULwSZ0u/QEV0fmPNgeG+DnYMHTOqTSgnCijf1D1kL1dEC6qnUx3mKJ2zEWaK5m
	 h3HlN+tvUag+axPDJhza7XyHavdZtHLQt3ztWH3g6fXTvSVN9Ea7/ttD9edLWqF8aVNr9
	 75NKAMeGhPso1mCy9MBHIJxd+B6O1CCkYtARNQWJR58xtAsccXYxjNwKgxfKuqUlxdqlg
	 6rS3MSAAv1F12akvZthJSHAYX4V5eaBqjaW41J8m5+dGLXYDbAyuVmWvc88NK1cUMaK45
	 0UVVv8AttxKF1GAOVgORkoJznPPj9arJmtFvRlB8DDiGoppSSqlSxXp9pHUuNNGU3hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356299;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xBiUiZr9o09Fbh88gWNDuuL8sh3xMc50SYFK0Gd9Pbo=;
	b=s9oKVaqyzPnP4azXhL34oN6oxcLAMc9/H4oY7QdVBEM74Z0tTulVHNYbLU2mZsZhn9F2
	 d+rsuKQ6CGJ4HLQBfx/aUywV//h5QBAYHBWEfcG7OmNN5q75jgx0mZEIHcXDweF/XH7GQ
	 r1EAjgIY8rnah+fKpCYQwSVLdY/NQNXKt6j4+EZsaJRBwzVPKKylVl0wt5mf9rKTyJYlg
	 bloh4DKWEj/+U4t9n6rFj9y9y8fsP94FcAA2ls3SelxTlr+Tjl/m9mPI4ZNG33o42wkuQ
	 ieAIsea036LMExFeL0VN5lh9OMPWmfxy4omehCnmqNsAjR3QimPzz2Pnq1lKRbMrk/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r+fQLDsd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B6D8606A330;
	Fri,  4 Dec 2026 03:51:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r+fQLDsd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DFD21F000CE;
	Fri,  4 Dec 2026 03:51:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796356299;
	bh=xBiUiZr9o09Fbh88gWNDuuL8sh3xMc50SYFK0Gd9Pbo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=r+fQLDsdmDN81R0JBiQkKidJaP+lUd/j2u3OZekRMXMjcPihGZ19lVPXq1XRkKt6G
	 o4V7mNr/+Z9sxedgP3YMoNzSvMOkQJGhI0j8tU2iKWPfJnntMPq61JtuxIjzlvbl9I
	 vy7zigCUdEE1IXgDFq7e2K5G4brrAjnMcbLBmnGk=
Date: Thu, 3 Dec 2026 23:16:45 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Mohammad Mosafer <mohsafer@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+6227549bd2c8a1ec8ba0@syzkaller.appspotmail.com
Subject: Re: [PATCH v4] usb: gadget: f_fs: fix use-after-free in ffs_closed()
 on umount
Message-ID: <2026120316-slicer-twiddle-2f8c@gregkh>
References: <sashiko-outbox-225940@kernel.org>
 <20261120194656.336875-1-mohsafer@gmail.com>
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
In-Reply-To: <20261120194656.336875-1-mohsafer@gmail.com>

On Fri, Nov 20, 2026 at 01:46:56PM -0600, Mohammad Mosafer wrote:
> ffs_free_inst() releases the ffs_dev with ffs_release_dev() and only
> then re-acquires ffs_dev_lock to free it with _ffs_free_dev().  In
> between, the dev is still linked on the ffs_devices list while already
> marked unmounted, so a concurrent mount(2) of functionfs finds it by
> name in ffs_acquire_dev() and links a fresh ffs_data to the doomed dev
> (ffs_data->private_data = dev).  _ffs_free_dev() then kfrees the dev,
> and when that mount is torn down, ffs_closed() dereferences the stale
> ffs->private_data:
> 
>   BUG: KASAN: slab-use-after-free in ffs_data_clear+0x438/0x530
>   Write of size 1 at addr ffff88810594664a by task repro/116
>     ffs_data_clear+0x438/0x530
>     ffs_fs_kill_sb+0x7b/0x510
>     deactivate_locked_super+0xa9/0x200
>     cleanup_mnt+0x255/0x380
>     ... reached via umount(2)
>   Freed by task 112:
>     kfree+0x127/0x3b0
>     ffs_free_inst+0x10c/0x1a0
>     usb_put_function_instance+0x8a/0xc0
>     configfs_rmdir+0x773/0x9c0
>   Allocated by task 113:
>     ffs_alloc_inst+0x109/0x360
>     function_make+0x138/0x330
>     configfs_mkdir+0x48b/0x1090
> 
> Hold ffs_dev_lock across the release and the free so that a released
> dev is never findable, splitting ffs_release_dev() into a lock-assuming
> _ffs_release_dev() (matching the _ffs_* convention in this file) and
> enforcing its caller-holds-the-lock contract with lockdep_assert_held().
> For the same reason, re-read ffs->private_data under ffs_dev_lock in
> ffs_data_put(): the argument read there was unlocked, so a concurrent
> ffs_free_inst() could unlink and free the dev while the putter waited
> on the mutex, and the subsequent ffs_release_dev() would dereference
> the freed dev.  The now unreached ffs_release_dev() wrapper is dropped;
> its remaining callers use _ffs_release_dev() with the lock held.
> 
> The race was reproduced with a multi-threaded harness racing configfs
> mkdir/rmdir of the ffs instance against mount/umount of functionfs on
> a KASAN kernel: the unpatched kernel reports the use-after-free
> reliably (2/2 runs), the patched kernel survives an extended soak with
> identical churn (2/2 runs clean).
> 
> Reported-by: syzbot+6227549bd2c8a1ec8ba0@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=6227549bd2c8a1ec8ba0
> Fixes: ecfbd7b9054b ("usb: gadget: f_fs: Fix setting of device and driver data cross-references")
> Signed-off-by: Mohammad Mosafer <mohsafer@gmail.com>
> ---
> 
> Hi Greg,
> 
> Right - the comment duplicated the commit message, so it is gone.  The
> lock contract is now enforced with lockdep_assert_held(&ffs_lock)
> instead of the comment; ffs_lock is the mutex behind the
> ffs_dev_lock()/ffs_dev_unlock() wrappers.
> 
> The Fixes tag is corrected in this version: the release-then-free
> window in ffs_free_inst() and the unlocked ffs->private_data read in
> ffs_data_put() were introduced by ecfbd7b9054b, not by 5920cda627688c
> which predates the bug.
> 
> Changes in v4:
> - Fix the Fixes tag: the defective shape (the release-then-free window
>   in ffs_free_inst() and the unlocked ffs->private_data read in
>   ffs_data_put()) was introduced by ecfbd7b9054b ("usb: gadget: f_fs:
>   Fix setting of device and driver data cross-references"), not by
>   5920cda627688c, which predates the bug (Sashiko review bot).
> 
> Link to v3: https://lore.kernel.org/r/20261120192415.335646-1-mohsafer@gmail.com
> 
> Changes in v3:
> - Drop the explanatory comment in ffs_free_inst(); it duplicated the
>   commit message (Greg KH).
> - Enforce the caller-holds-the-lock contract of _ffs_release_dev()
>   with lockdep_assert_held(&ffs_lock) instead of a comment (Greg KH).
> 
> Link to v2: https://lore.kernel.org/r/20261006214940.158352-1-mohsafer@gmail.com
> 
> Changes in v2:
> - Re-read ffs->private_data under ffs_dev_lock in ffs_data_put(): the
>   unlocked argument read raced with a concurrent ffs_free_inst() freeing
>   the dev while the putter waited on ffs_dev_lock (flagged by the
>   Sashiko review bot).
> - Drop the now-unused ffs_release_dev() wrapper.
> 
>  drivers/usb/gadget/function/f_fs.c | 19 +++++++++++++-------
>  1 file changed, 12 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/function/f_fs.c
> index c64a268e98a4..3aab4c28e310 100644
> --- a/drivers/usb/gadget/function/f_fs.c
> +++ b/drivers/usb/gadget/function/f_fs.c
> @@ -288,7 +288,7 @@ static struct ffs_dev *_ffs_find_dev(const char *name);
>  static struct ffs_dev *_ffs_alloc_dev(void);
>  static void _ffs_free_dev(struct ffs_dev *dev);
>  static int ffs_acquire_dev(const char *dev_name, struct ffs_data *ffs_data);
> -static void ffs_release_dev(struct ffs_dev *ffs_dev);
> +static void _ffs_release_dev(struct ffs_dev *ffs_dev);
>  static int ffs_ready(struct ffs_data *ffs);
>  static void ffs_closed(struct ffs_data *ffs);
>  static void ffs_reset_work(struct work_struct *work);
> @@ -2231,7 +2231,14 @@ static void ffs_data_put(struct ffs_data *ffs)
>  	if (refcount_dec_and_test(&ffs->ref)) {
>  		pr_info("%s(): freeing\n", __func__);
>  		ffs_data_clear(ffs);
> -		ffs_release_dev(ffs->private_data);
> +		/*
> +		 * ffs->private_data must be re-read under ffs_dev_lock:
> +		 * a concurrent ffs_free_inst() may have NULLed it and
> +		 * freed the dev it pointed to.
> +		 */
> +		ffs_dev_lock();
> +		_ffs_release_dev(ffs->private_data);
> +		ffs_dev_unlock();
>  		BUG_ON(waitqueue_active(&ffs->ev.waitq) ||
>  		       swait_active(&ffs->ep0req_completion.wait) ||
>  		       waitqueue_active(&ffs->wait));
> @@ -4147,8 +4154,8 @@ static void ffs_free_inst(struct usb_function_instance *f)
>  	struct f_fs_opts *opts;
>  
>  	opts = to_f_fs_opts(f);
> -	ffs_release_dev(opts->dev);
>  	ffs_dev_lock();
> +	_ffs_release_dev(opts->dev);
>  	_ffs_free_dev(opts->dev);
>  	ffs_dev_unlock();
>  	kfree(opts);
> @@ -4363,9 +4370,9 @@ static int ffs_acquire_dev(const char *dev_name, struct ffs_data *ffs_data)
>  	return ret;
>  }
>  
> -static void ffs_release_dev(struct ffs_dev *ffs_dev)
> +static void _ffs_release_dev(struct ffs_dev *ffs_dev)
>  {
> -	ffs_dev_lock();
> +	lockdep_assert_held(&ffs_lock);
>  
>  	if (ffs_dev && ffs_dev->mounted) {
>  		ffs_dev->mounted = false;
> @@ -4377,8 +4384,6 @@ static void ffs_release_dev(struct ffs_dev *ffs_dev)
>  		if (ffs_dev->ffs_release_dev_callback)
>  			ffs_dev->ffs_release_dev_callback(ffs_dev);
>  	}
> -
> -	ffs_dev_unlock();
>  }
>  
>  static int ffs_ready(struct ffs_data *ffs)
> -- 
> 2.34.1
> 

Isn't this fixed cleaner by:
	https://lore.kernel.org/r/20261120210616.2293426-1-shuangpeng.kernel@gmail.com

If not, please resend and explain why that commit does not fix this
issue.

thanks,

greg k-h
