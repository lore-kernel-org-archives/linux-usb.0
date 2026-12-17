Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499210;
	b=lXcKHCF42H7Z2upKf89p+xXJPtPDfeUTIoCRScKMPqelwiP8bWmhwXMHJ05hJlWGrjeT
	 9FvqffOd15EmcZvkoMy8R8Pr4CIVWu9rqckTfn56qIH6q5UCGFgft7S3Xkh17D6g24mlg
	 01Z/a/W6t0kMxokW/X7g/m2wsYIDCjnD3Sdo117NR/v6JoDv5PFtMvpnz74cRi4lOMM9l
	 yVXtgPBmuNb4ujeHSmkoHfxPr2eCODHeyCLDxvyym0h9rRITYQEXERkYrKzDYodsD03+V
	 8P9VxEFFTOk/5Clkydr2y1nHijGZQJtmYOTtvx6rbFzCEUoWLGAZVt9+LkxQiS1P5dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499210;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MBypinN69PxVd1HduAa2B/zzxknC48lrvUEl0st2Ewc=;
	b=N/aoEocSErlnm2k4SBO7cjO6EL5eNidv9SF9WL6736J6+H84u7oPGjNzfswG2W559xFx
	 4iRyVBwpGEYkc8BbXWF/33K/exNSbOcLjZYVzNormbtDSbkBJZ4G3RNrLCxJCyaS86GYV
	 B5kERWFh2uexnk2vyNq10ykwEwUlM8HXD9Tapabg49xcfFGeIBQmzyGdKJy23NLYLmzYZ
	 fuGdmlWdAKihNxlAKEmKtL6R5WLmskudqFd6bkJ/VkgKtBrul8Z1XOHnldHguef2N9gAA
	 UJGl5m61C67nH2UMQNZ/swfZhQHxSPyDyW+fYTzN4NalTLFqnXR3hQU11Nxz5noPxNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9zaAS9Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E386E606A331
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 09:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9zaAS9Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 831541F00936;
	Thu, 17 Dec 2026 09:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499209;
	bh=MBypinN69PxVd1HduAa2B/zzxknC48lrvUEl0st2Ewc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=O9zaAS9Qpc+WjtJZ6kbw+lL0KH+Cc43itU9bwT0/WVY20sJqLksS9zQrbcwFzqSCH
	 7IjiZOwwmVVgUFZLf/IQlinduxCf1VvVEXTT5uPiCwcEqUeV9PCPghkFaK7YzrnLgX
	 vP3Nho8XWbLNAre2BySwYg7+5kRqrDrca8xdxMxuOKHaSmM8B5qUPPLD/IkzWbPOu2
	 /Yo/izZF25JWaj/TuCjVyDWtxABzK9PqoLjiDthlbo67LxzFtwzSqaarCDf2UWY9S0
	 0wyNwohEP62jIT/wyqOe/y13AY44pLA5K/ZQwVKRMG77Q0swn4j1DUxqClNTAKraLU
	 YJOcX3AmmWDYg==
Message-ID: <sashiko-outbox-274879@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_mass_storage: use kern_path() and
 file_open_root()
Reply-To: sashiko-reviews@lists.linux.dev
To: syzbot <syzbot@kernel.org>, linux-usb@vger.kernel.org
In-Reply-To: <f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org>
References: <f403ecb8-069a-4a9a-b676-70d8f92c872e@mail.kernel.org>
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
Date: Thu, 17 Dec 2026 09:20:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: gadget: fsg_lun_open() still opens configfs/sysfs files
  and deadlocks
--

commit 56ec609832115fe197c55b66e043219834766efa
Author: Krystian Kaniewski <krystianmkaniewski@gmail.com>

usb: gadget: f_mass_storage: use kern_path() and file_open_root()

This commit resolves the backing file path in fsg_lun_open() with
kern_path(), checks that the inode is a regular file or block device,
and opens it with file_open_root() instead of filp_open().

Link: https://syzkaller.appspot.com/ai_job?id=3D51bc4b0c-018c-49b6-ba27-c5a=
411bdae5b

> diff --git a/drivers/usb/gadget/function/storage_common.c b/drivers/usb/g=
adget/function/storage_common.c
> index 75831f2c7abeb..aa0b70f7fa32a 100644
> --- a/drivers/usb/gadget/function/storage_common.c
> +++ b/drivers/usb/gadget/function/storage_common.c

[ ... ]

> @@ -180,23 +181,38 @@ int fsg_lun_open(struct fsg_lun *curlun, const char=
 *filename)
>  {
>  	int				ro;
>  	struct file			*filp =3D NULL;
> -	int				rc =3D -EINVAL;
> +	int				rc;
>  	struct inode			*inode =3D NULL;
> +	struct path			path;
>  	loff_t				size;
>  	loff_t				num_sectors;
>  	loff_t				min_sectors;
>  	unsigned int			blkbits;
>  	unsigned int			blksize;
> =20
> +	rc =3D kern_path(filename, LOOKUP_FOLLOW, &path);
> +	if (rc) {
> +		LINFO(curlun, "unable to open backing file: %s\n", filename);
> +		return rc;
> +	}
> +
> +	inode =3D d_backing_inode(path.dentry);
> +	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode)) {
> +		LINFO(curlun, "invalid file type: %s\n", filename);
> +		path_put(&path);
> +		return -EINVAL;
> +	}
> +
>  	/* R/W if we can, R/O if we must */
>  	ro =3D curlun->initially_ro;
>  	if (!ro) {
> -		filp =3D filp_open(filename, O_RDWR | O_LARGEFILE, 0);
> +		filp =3D file_open_root(&path, "", O_RDWR | O_LARGEFILE, 0);
>  		if (PTR_ERR(filp) =3D=3D -EROFS || PTR_ERR(filp) =3D=3D -EACCES)
>  			ro =3D 1;
>  	}
>  	if (ro)
> -		filp =3D filp_open(filename, O_RDONLY | O_LARGEFILE, 0);
> +		filp =3D file_open_root(&path, "", O_RDONLY | O_LARGEFILE, 0);
> +	path_put(&path);

[Severity: Medium]
Can fsg_lun_open() still open configfs attributes and deadlock on
frag->frag_sem?

Configfs attribute inodes are created as S_IFREG with i_size set to
PAGE_SIZE, so they pass the S_ISREG() check and are opened synchronously
by file_open_root().

CPU0                                CPU1
flush_write_buffer()
  down_read(&frag->frag_sem)
                                    configfs_unregister_group()
                                      down_write(&frag->frag_sem)
  fsg_store_file()
    fsg_lun_open()
      file_open_root()
        __configfs_open_file()
          down_read(&frag->frag_sem)  <-- deadlocks behind writer

Because rw_semaphore read locks are non-recursive and all configfs
fragments share one lockdep class, writing a configfs attribute path to
lun.0/file triggers a lockdep warning immediately and deadlocks against a
concurrent configfs_rmdir() or configfs_unregister_group().

The same recursion happens on sysfs, where kernfs_fop_write_iter() holds
kernfs_get_active_of() while kernfs_fop_open() calls kernfs_get_active().
When no writer races, fsg_lun_open() attaches the virtual attribute file
as curlun->filp, pinning the owning module via try_module_get().

Passing an empty filename to file_open_root() also relies on an
undocumented VFS LAST_ROOT short-circuit in open_last_lookups() to skip
mnt_want_write().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/f403ecb8-069a-4a9a-=
b676-70d8f92c872e@mail.kernel.org?part=3D1
